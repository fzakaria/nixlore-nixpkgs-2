From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnvidia-container-1.0.6.drv fails to build: missing rpcgen
Date: Sat, 24 Oct 2020 15:03:51 +0000
Message-ID: <101517.c715927531@nixpkgs.nixlore.dev>
In-Reply-To: <101517@nixpkgs.nixlore.dev>
References: <101517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101517#issuecomment-715927531
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also see the same problem here:

https://github.com/NixOS/nixpkgs/issues/89166

After looking around, I can't seem to find a proper rpcgen. I tried the following:
```diff
diff --git a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
index 5b97d7fffa2..984e8da4130 100644
--- a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
+++ b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, pkgconfig, libelf, libcap, libseccomp }:
+{ stdenv, lib, fetchFromGitHub, pkgconfig, libelf, libcap, libseccomp, rpcsvc-proto }:
 
 with lib; let
 
@@ -42,7 +42,7 @@ in stdenv.mkDerivation rec {
     touch deps/src/nvidia-modprobe-${modp-ver}/.download_stamp
   '';
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig rpcsvc-proto ];
 
   buildInputs = [ libelf libcap libseccomp ];
```
that provides a rpcgen, but got errors
```
gcc -fPIC -std=gnu11 -O2 -g -fdata-sections -ffunction-sections -fstack-protector -fno-strict-aliasing -fvisibility=hidden -Wall -Wextra -Wcast-align -Wpointer-arith -Wmissing-prototypes -Wnonnull -Wwrite-strings -Wlogical-op -Wformat=2 -Wmissing-format-attribute -Winit-self -Wshadow -Wstrict-prototypes -Wunreachable-code -Wconversion -Wsign-conversion -Wno-unknown-warning-option -Wno-format-extra-args -Wno-gnu-alignof-expression  -DNV_LINUX -isystem /build/source/deps/nix/store/chz7gx3jbzqpsaj5hxyf2a7ws294q33i-libnvidia-container-1.0.6/include -include /build/source/src/build.h -DWITH_LIBELF -DWITH_SECCOMP -I/nix/store/mmcj5dvbjc6d9rac1hb0an658s3lbd0q-libseccomp-2.5.0-dev/include -D_GNU_SOURCE -D_FORTIFY_SOURCE=2  -DNDEBUG -MMD -MF /build/source/src/driver.d -c -o /build/source/src/driver.lo /build/source/src/driver.c
In file included from /build/source/src/driver.c:24:
/build/source/src/driver_rpc.h:9:10: fatal error: rpc/rpc.h: No such file or directory
    9 | #include <rpc/rpc.h>
      |          ^~~~~~~~~~~
compilation terminated.
make: *** [Makefile:177: /build/source/src/driver.lo] Error 1
```
