From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: ensure existence of some $out/nix-support/*
Date: Thu, 02 Jul 2020 19:16:58 +0000
Message-ID: <92086.patch.b64db333e489@nixpkgs.nixlore.dev>
In-Reply-To: <92086@nixpkgs.nixlore.dev>
References: <92086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92086/commits/b64db333e48951e137acae408c6387fbf752080e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done because of f3f7612a409.  Now it's possible to simply use
$(< ${stdenv.cc}/nix-support/libcxx-cxxflags)
---
 pkgs/build-support/cc-wrapper/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index e23d1c6dd4e6..945c20a50322 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -229,7 +229,7 @@ stdenv.mkDerivation {
 
   postFixup =
     ''
-      # Backwards compatability for packages expecting this file, e.g. with
+      # Backwards compatibility for packages expecting this file, e.g. with
       # `$NIX_CC/nix-support/dynamic-linker`.
       #
       # TODO(@Ericson2314): Remove this after stable release and force
@@ -240,6 +240,8 @@ stdenv.mkDerivation {
       if [[ -f "$bintools/nix-support/dynamic-linker-m32" ]]; then
         ln -s "$bintools/nix-support/dynamic-linker-m32" "$out/nix-support"
       fi
+
+      touch "$out"/nix-support/{cc-cflags,cc-cflags-before,cc-ldflags,libc-cflags}
     ''
 
     + optionalString isClang ''
@@ -294,6 +296,7 @@ stdenv.mkDerivation {
       ## General libc++ support
       ##
 
+      touch "$out"/nix-support/{libcxx-cxxflags,libcxx-ldflags}
     ''
     + optionalString (libcxx == null && cc ? gcc) ''
       for dir in ${cc.gcc}/include/c++/*; do
