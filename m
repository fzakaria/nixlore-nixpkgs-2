From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: fix static build
Date: Tue, 04 Jan 2022 18:10:31 +0000
Message-ID: <153498.patch.dd8012c5df40@nixpkgs.nixlore.dev>
In-Reply-To: <153498@nixpkgs.nixlore.dev>
References: <153498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153498/commits/dd8012c5df40c026a7445adc5ca33d5f43f3b6c1
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libselinux/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
index fd697fed7763..e7c076d13814 100644
--- a/pkgs/os-specific/linux/libselinux/default.nix
+++ b/pkgs/os-specific/linux/libselinux/default.nix
@@ -1,10 +1,12 @@
 { lib, stdenv, fetchurl, fetchpatch, buildPackages, pcre, pkg-config, libsepol
 , enablePython ? !stdenv.hostPlatform.isStatic, swig ? null, python3 ? null
-, fts
+, fts, musl-fts
 }:
 
 assert enablePython -> swig != null && python3 != null;
-
+let
+  myFts = if stdenv.hostPlatform.isStatic then musl-fts else fts;
+in
 with lib;
 
 stdenv.mkDerivation rec {
@@ -41,13 +43,14 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ pkg-config python3 ] ++ optionals enablePython [ swig ];
-  buildInputs = [ libsepol pcre fts ] ++ optionals enablePython [ python3 ];
+  buildInputs = [ libsepol pcre myFts ] ++ optionals enablePython [ python3 ];
 
   # drop fortify here since package uses it by default, leading to compile error:
   # command-line>:0:0: error: "_FORTIFY_SOURCE" redefined [-Werror]
   hardeningDisable = [ "fortify" ];
 
   NIX_CFLAGS_COMPILE = "-Wno-error";
+  NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isStatic "-lfts";
 
   makeFlags = [
     "PREFIX=$(out)"
