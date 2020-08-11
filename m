From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk11: 11.0.8+10 -> 11.0.8-ga
Date: Tue, 11 Aug 2020 01:55:09 +0000
Message-ID: <95123.patch.dc3f7f059873@nixpkgs.nixlore.dev>
In-Reply-To: <95123@nixpkgs.nixlore.dev>
References: <95123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95123/commits/dc3f7f059873ed42dba58969549e92dee4efad8a
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise the build of openjfx 14 fails with a disallowed reference to
jdk 11, somewhat mysteriously.

fixes #95117
---
 pkgs/development/compilers/openjdk/11.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/11.nix b/pkgs/development/compilers/openjdk/11.nix
index 5011fd39e2f0..a4ba14a6c084 100644
--- a/pkgs/development/compilers/openjdk/11.nix
+++ b/pkgs/development/compilers/openjdk/11.nix
@@ -12,15 +12,15 @@ let
   major = "11";
   minor = "0";
   update = "8";
-  build = "10";
+  build = "-ga";
 
   openjdk = stdenv.mkDerivation rec {
     pname = "openjdk" + lib.optionalString headless "-headless";
-    version = "${major}.${minor}.${update}+${build}";
+    version = "${major}.${minor}.${update}${build}";
 
     src = fetchurl {
       url = "http://hg.openjdk.java.net/jdk-updates/jdk${major}u/archive/jdk-${version}.tar.gz";
-      sha256 = "1sdncn1bk4h8xxfnmrl1125maqy6mc0v0y1dyifwsa04wasj9hbz";
+      sha256 = "1av13l7lccagg7g2r2l1s29fw75csaza8ffxzbm3fshws7pgsx9c";
     };
 
     nativeBuildInputs = [ pkgconfig autoconf ];
