provider "aws" {
    region = "us-east-1a"
  
}

resource "aws_instance" "myinstance" {
    ami = "ami-0ecb62995f68bb549"
    instance_type = "t3.micro"
    vpc_security_group_ids = [ "sg-02bcccca23ac880f9" ]
    key_name = "mykey"
    availability_zone = "us-east-1a"
     tags = {
        name = "myinstance"
    }
  
}