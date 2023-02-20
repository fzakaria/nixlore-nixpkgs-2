From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hardening flags: add `FORTIFY_SOURCE=3` support
Date: Mon, 20 Feb 2023 23:01:55 +0000
Message-ID: <212498.c1437650556@nixpkgs.nixlore.dev>
In-Reply-To: <212498@nixpkgs.nixlore.dev>
References: <212498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212498#issuecomment-1437650556
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. Could it be that we lost `fortify` unconditionally? `NIX_DEBUG=1` says it's off for that file:

```diff
--- a/pkgs/development/libraries/libomxil-bellagio/default.nix
+++ b/pkgs/development/libraries/libomxil-bellagio/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
     if stdenv.cc.isGNU then "-Wno-error=array-bounds -Wno-error=stringop-overflow=8"
     else "-Wno-error=absolute-value -Wno-error=enum-conversion -Wno-error=logical-not-parentheses -Wno-error=non-literal-null-conversion";

+  NIX_DEBUG="1";
+
   meta = with lib; {
     homepage = "https://omxil.sourceforge.net/";
     description = "An opensource implementation of the Khronos OpenMAX Integration Layer API to access multimedia components";
```

```
libomxil-bellagio> HARDENING: disabled flags: pie fortify
libomxil-bellagio> HARDENING: Is active (not completely disabled with "all" flag)
libomxil-bellagio> HARDENING: enabling pic
libomxil-bellagio> HARDENING: enabling format
libomxil-bellagio> HARDENING: enabling stackprotector
libomxil-bellagio> HARDENING: enabling strictoverflow
libomxil-bellagio> extra flags before to /nix/store/0spl4agq94fairydh94xjmsm47zfk684-gcc-12.2.0/bin/gcc:
libomxil-bellagio>   -fPIC
libomxil-bellagio>   -Wformat
libomxil-bellagio>   -Wformat-security
libomxil-bellagio>   -Werror=format-security
libomxil-bellagio>   -fstack-protector-strong
libomxil-bellagio>   --param
libomxil-bellagio>   ssp-buffer-size=4
libomxil-bellagio>   -fno-strict-overflow
libomxil-bellagio> original flags to /nix/store/0spl4agq94fairydh94xjmsm47zfk684-gcc-12.2.0/bin/gcc:
libomxil-bellagio>   -DHAVE_CONFIG_H
libomxil-bellagio>   -I.
libomxil-bellagio>   -I../..
libomxil-bellagio>   -I../../include
libomxil-bellagio>   -I../../src
libomxil-bellagio>   -Wall
libomxil-bellagio>   -Werror
libomxil-bellagio>   -DCONFIG_DEBUG_LEVEL=0
libomxil-bellagio>   -c
libomxil-bellagio>   omx_base_component.c
libomxil-bellagio> extra flags after to /nix/store/0spl4agq94fairydh94xjmsm47zfk684-gcc-12.2.0/bin/gcc:
libomxil-bellagio>   -B/nix/store/fcx9kxk5lnzw6wj9wsrfwbfmyapvp1x3-glibc-2.35-224/lib/
libomxil-bellagio>   -idirafter
libomxil-bellagio>   /nix/store/7g4gmx9injcjkcm87jjbkqb3mvjzdfq1-glibc-2.35-224-dev/include
libomxil-bellagio>   -idirafter
libomxil-bellagio>   /nix/store/0spl4agq94fairydh94xjmsm47zfk684-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/include-fixed
libomxil-bellagio>   -B/nix/store/pwz9248d67bbf1rwlcl22kb7bq2n5znb-gcc-12.2.0-lib/lib
libomxil-bellagio>   -B/nix/store/kppvssg3zckrry3xy3d7v07k8nz086bn-gcc-wrapper-12.2.0/bin/
libomxil-bellagio>   -Wno-error=array-bounds
libomxil-bellagio>   -Wno-error=stringop-overflow=8
libomxil-bellagio>   -frandom-seed=1303k8pk7r
```
