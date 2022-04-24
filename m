From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstdcxx5: avoid gcc-11.2.0 as it ICEs on -Wtraditional cpp
Date: Sun, 24 Apr 2022 17:51:02 +0000
Message-ID: <170117.patch.cc60cd336531@nixpkgs.nixlore.dev>
In-Reply-To: <170117@nixpkgs.nixlore.dev>
References: <170117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170117/commits/cc60cd3365314f608cc6ef958512a8e6cc002cb1
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Issue #170055 crimsonalucard noticed that gcc-11.2.0 ICEs when
builds libstdcxx5:

    $ gcc -c ... -Wtraditional ... regex.c -o regex.o
    ...
    ...-glibc-2.34-115-dev/include/sys/cdefs.h:1: internal compiler error: Segmentation fault
        1 | /* Copyright (C) 1992-2021 Free Software Foundation, Inc.
          |
    0x15f6767 internal_error(char const*, ...)
            ???:0
    0x16238d4 cpp_sys_macro_p(cpp_reader*)

It's a know gcc-11 regression which should be fixed in upcoming release:
    https://gcc.gnu.org/PR101638

Meanwhile let's fall back to gcc-10.

Closes: https://github.com/NixOS/nixpkgs/issues/170055
---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b264e90bc9c7..bdd8c2d63e80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15167,7 +15167,11 @@ with pkgs;
       then targetPackages.stdenv.cc.cc
     else gcc.cc;
 
-  libstdcxx5 = callPackage ../development/libraries/gcc/libstdc++/5.nix { };
+  libstdcxx5 = callPackage ../development/libraries/gcc/libstdc++/5.nix {
+    # gcc-11.2.0 has a bug in cpp: https://github.com/NixOS/nixpkgs/issues/170055
+    # TODO: remove stdenv override when nixpkgs gets updated to gcc-11.3.0.
+    stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;
+  };
 
   libsigrok = callPackage ../development/tools/libsigrok {
     python = python3;
