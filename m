From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microserver: init at 0.1.8
Date: Sat, 12 Sep 2020 18:25:02 +0000
Message-ID: <97748.c691527193@nixpkgs.nixlore.dev>
In-Reply-To: <97748@nixpkgs.nixlore.dev>
References: <97748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97748#issuecomment-691527193
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine to me now:
````
$ ./result/bin/microserver
MicroServer running on port 9090!
Serving .
Spa support: true. Root: index.html
A((File { resp: Response { status: 200, version: HTTP/1.1, headers: {"content-length": "0", "content-type": "text/html", "accept-ranges": "bytes", "las
t-modified": "Sat, 12 Sep 2020 18:24:28 GMT"}, body: Body(Streaming) }, path: ArcPath("./index.html") },))
````
````
$ curl -vk http://localhost:9090
*   Trying ::1:9090...
* connect to ::1 port 9090 failed: Connection refused
*   Trying 127.0.0.1:9090...
* Connected to localhost (127.0.0.1) port 9090 (#0)
> GET / HTTP/1.1
> Host: localhost:9090
> User-Agent: curl/7.71.0
> Accept: */*
>
* Mark bundle as not supporting multiuse
< HTTP/1.1 404 Not Found
< content-length: 0
< date: Sat, 12 Sep 2020 18:24:11 GMT
<
* Connection #0 to host localhost left intact
[antix1](0) /home/kaction
$ curl -vk http://localhost:9090
*   Trying ::1:9090...
* connect to ::1 port 9090 failed: Connection refused
*   Trying 127.0.0.1:9090...
* Connected to localhost (127.0.0.1) port 9090 (#0)
> GET / HTTP/1.1
> Host: localhost:9090
> User-Agent: curl/7.71.0
> Accept: */*
>
* Mark bundle as not supporting multiuse
< HTTP/1.1 200 OK
< content-length: 0
< content-type: text/html
< accept-ranges: bytes
< last-modified: Sat, 12 Sep 2020 18:24:28 GMT
< date: Sat, 12 Sep 2020 18:24:33 GMT
<
* Connection #0 to host localhost left intact
````
````
/nix/store/priy7pz2qrk1z645hgybgj24s1frvbas-microserver-0.1.8      35821656
````
````
