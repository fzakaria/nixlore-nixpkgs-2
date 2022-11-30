From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] gatling: fix undefined reference to 'crypt'
Date: Wed, 30 Nov 2022 20:38:48 +0000
Message-ID: <203751.c1332710364@nixpkgs.nixlore.dev>
In-Reply-To: <203751@nixpkgs.nixlore.dev>
References: <203751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203751#issuecomment-1332710364
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gatling uses crypt for implemeting .htaccess. Gatling builds, but crashes on making a request to a protected folder:

```
$ cat secret/.htaccess
Realm
blobcat:$6$A2tawjH0owwmsd3C$SGoSRmDVHAl4RrbO6ySdRupWl93gcIpPCm3vJrNrimwE8.tP1T0Pk5P.g/o2sPkrhyWgrmLVQGbZAG.xrg7hh/

$ ./result/bin/gatling &
[1] 1942964
warning: could not bind to SMB port; SMB will be unavailable.
starting_up 0 :: 8000
start_ftp 0 :: 2121

$ curl 'http://localhost:8000/secret/' --user blobcat:Solarwinds123!
accept 8 127.0.0.1 43320 1 http
curl: (52) Empty reply from server
[1]+  Segmentation fault      (core dumped) ./result/bin/gatling
```
