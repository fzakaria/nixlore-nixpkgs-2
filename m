From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxychains-ng: fix build on aarch64-darwin
Date: Thu, 13 Jan 2022 05:57:57 +0000
Message-ID: <154790.c1011820967@nixpkgs.nixlore.dev>
In-Reply-To: <154790@nixpkgs.nixlore.dev>
References: <154790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154790#issuecomment-1011820967
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-darwin build fails with:

```
clang -DSUPER_SECURE -DHAVE_CLOCK_GETTIME -Wall -O0 -g -std=c99 -D_GNU_SOURCE -pipe  -DIS_MAC=1 -DLIB_DIR=\"/nix/store/3vljg2s3c795v3fgqjfwnlsrcyzimc0h-proxychains-ng-4.15/lib\" -DSYSCONFDIR=\"/nix/store/3vljg2s3c795v3fgqjfwnlsrcyzimc0h-proxychains-ng-4.15/etc\" -DDLL_NAME=\"libproxychains4.dylib\"  -fPIC -c -o src/core.o src/core.c
src/core.c:996:25: error: too many arguments provided to function-like macro invocation
                       (char[]){127,0,0,1}, 4);
                                      ^
/nix/store/8xkv6d53n2hznyvf1vsyknqz4awj77i7-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
#define memcpy(dest, src, len)                                  \
        ^
src/core.c:995:3: note: parentheses are required around macro argument containing braced initializer list
                memcpy(&((struct sockaddr_in *) &space->sockaddr_space)->sin_addr,
                ^
1 error generated.
make: *** [Makefile:88: src/core.o] Error 1
```
