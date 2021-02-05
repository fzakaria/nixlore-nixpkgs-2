From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: undefined symbol __clock_nanosleep in librt.so
Date: Fri, 05 Feb 2021 22:33:07 +0000
Message-ID: <95425.c774324291@nixpkgs.nixlore.dev>
In-Reply-To: <95425@nixpkgs.nixlore.dev>
References: <95425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95425#issuecomment-774324291
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this should be reopened. I can reproduce it on latest nixpkgs. To reproduce:

```
# First, setup this binary cache: https://github.com/obsidiansystems/obelisk#installing-obelisk
$ git clone https://github.com/srid/emanote.git -b hls-librt-error
...
$ nix-shell --run "haskell-language-server common/src/Common/Route.hs"
[...]
File:     /home/srid/code/emanote/common/src/Common/Route.hs
Hidden:   no
Range:    1:1-2:1
Source:   typecheck
Severity: DsError
Message: 
  Unexpected usage error
  can't load .so/.DLL for: /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/librt.so
  (/nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/librt.so: undefined symbol:
  __clock_nanosleep, version GLIBC_PRIVATE)
Files that failed:
 * /home/srid/code/emanote/common/src/Common/Route.hs
```
