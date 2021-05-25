From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Tue, 25 May 2021 05:49:04 +0000
Message-ID: <123298.c847555024@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-847555024
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff <(bzcat /nix/var/log/nix/drvs/nc/423gxcdk2wypqzlzp2hna5ph58pnvs-webkitgtk-2.32.1.drv.bz2 | sed -e 's#/tmp/nix-build-webkitgtk-2.32.1.drv-1/##g') <(zcat webkitgtk.log.gz | sed -e 's#//private/tmp/nix-build-webkitgtk-2.32.1.drv-7/##g') > diff.gz
```
[diff.gz](https://github.com/NixOS/nixpkgs/files/6536774/diff.gz)

It sees no difference in cmake trace beyond
```
206c206
< webkitgtk-2.32.1/build/CMakeFiles/3.19.7/CMakeSystem.cmake(1):  set(CMAKE_HOST_SYSTEM Darwin-18.7.0 )
---
> webkitgtk-2.32.1/build/CMakeFiles/3.19.7/CMakeSystem.cmake(1):  set(CMAKE_HOST_SYSTEM Darwin-20.4.0 )
208c208
< webkitgtk-2.32.1/build/CMakeFiles/3.19.7/CMakeSystem.cmake(3):  set(CMAKE_HOST_SYSTEM_VERSION 18.7.0 )
---
> webkitgtk-2.32.1/build/CMakeFiles/3.19.7/CMakeSystem.cmake(3):  set(CMAKE_HOST_SYSTEM_VERSION 20.4.0 )
210c210
< webkitgtk-2.32.1/build/CMakeFiles/3.19.7/CMakeSystem.cmake(8):  set(CMAKE_SYSTEM Darwin-18.7.0 )
---
> webkitgtk-2.32.1/build/CMakeFiles/3.19.7/CMakeSystem.cmake(8):  set(CMAKE_SYSTEM Darwin-20.4.0 )
212c212
< webkitgtk-2.32.1/build/CMakeFiles/3.19.7/CMakeSystem.cmake(10):  set(CMAKE_SYSTEM_VERSION 18.7.0 )
---
> webkitgtk-2.32.1/build/CMakeFiles/3.19.7/CMakeSystem.cmake(10):  set(CMAKE_SYSTEM_VERSION 20.4.0 )
```
Perhaps next step could be running the build under dtruss (don't forget to let it trace children processes as well).
