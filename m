From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cc-wrapper: make it introspectable for tooling
Date: Tue, 18 Aug 2020 06:08:48 +0000
Message-ID: <95733.patch.11cb98c87343@nixpkgs.nixlore.dev>
In-Reply-To: <95733@nixpkgs.nixlore.dev>
References: <95733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95733/commits/11cb98c873431d38ee88a63da8a895a58c09d4cc
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At runtime in a nix-shell we want to find include paths
used by the current c/c++ compiler for use in c/c++ tooling i.e.
clangd/clang-tools.
---
 pkgs/build-support/cc-wrapper/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index f720319f5900..1a10184e9281 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -330,6 +330,27 @@ stdenv.mkDerivation {
       echo "-lc++abi" >> $out/nix-support/libcxx-ldflags
     '')
 
+    ##
+    ## Tooling support
+    ##
+
+    # At runtime we need these flags to find libc / c++ stdlib headers with tools such as clangd.
+    # We can read those by accessing $NIX_CC in a nix-shell.
+    # Multiple paths should be seperated by colon.
+    # We don't need this for libc yet, but we should keep the option open and make it consistent with c++.
+    + optionalString (libc != null) ''
+      echo ${libc_dev}${libc.incdir or "/include"} > $out/nix-support/cpath
+    ''
+    # c++ includes come from gcc
+    + optionalString (gccForLibs.langCC or false) ''
+      echo "$(echo ${gccForLibs}/include/c++/*):$(echo ${gccForLibs}/include/c++/*/${targetPlatform.config})" \
+        > $out/nix-support/cxxpath
+    ''
+    # c++ includes come from clang
+    + optionalString (libcxx != null) ''
+      echo "${stdenv.lib.getDev libcxx}/include/c++/v1" > $out/nix-support/cxxpath
+    ''
+
     ##
     ## Initial CFLAGS
     ##
