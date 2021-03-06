From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is not serving files
Date: Sat, 06 Mar 2021 10:05:39 +0000
Message-ID: <115208.c791906269@nixpkgs.nixlore.dev>
In-Reply-To: <115208@nixpkgs.nixlore.dev>
References: <115208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115208#issuecomment-791906269
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this in a VM with a user called "nixos". With this setup:
```
sudo install -d -m 755 -o nixos -g users /some /some/path
echo '<html><body>It works!</body></html>' | sudo tee /some/path/posts.html
sudo chown nixos:users /some/path/posts.html
```
I'm unable to reproduce this, nginx happily serves the file:
```
nixos@nixos ~> curl -v http://localhost:5000/posts.html
*   Trying ::1:5000...
* Connected to localhost (::1) port 5000 (#0)
> GET /posts.html HTTP/1.1
> Host: localhost:5000
> User-Agent: curl/7.74.0
> Accept: */*
> 
* Mark bundle as not supporting multiuse
< HTTP/1.1 403 Forbidden
< Server: nginx
< Date: Sat, 06 Mar 2021 10:01:30 GMT
< Content-Type: text/html
< Content-Length: 146
< Connection: keep-alive
< 
<html>
<head><title>403 Forbidden</title></head>
<body>
<center><h1>403 Forbidden</h1></center>
<hr><center>nginx</center>
</body>
</html>
* Connection #0 to host localhost left intact
```
However, if I remove `nixos` access to `/some` I can reproduce the permission denied:
```
nixos@nixos ~> sudo chown root:root /some; sudo chmod 700 /some
nixos@nixos ~> curl -v http://localhost:5000/posts.html
*   Trying ::1:5000...
* Connected to localhost (::1) port 5000 (#0)
> GET /posts.html HTTP/1.1
> Host: localhost:5000
> User-Agent: curl/7.74.0
> Accept: */*
> 
* Mark bundle as not supporting multiuse
< HTTP/1.1 403 Forbidden
< Server: nginx
< Date: Sat, 06 Mar 2021 10:01:30 GMT
< Content-Type: text/html
< Content-Length: 146
< Connection: keep-alive
< 
<html>
<head><title>403 Forbidden</title></head>
<body>
<center><h1>403 Forbidden</h1></center>
<hr><center>nginx</center>
</body>
</html>
* Connection #0 to host localhost left intact
```
Nginx needs the execute bit for all directories starting from / to be able to serve a file, see [this StackExchange post for example](https://serverfault.com/questions/748561/nginx-doesnt-have-permission-to-access-files-with-the-same-ownership/748562). Does your user have the right permissions for all directories in the path to the file you're trying to serve?
