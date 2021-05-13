From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copper: 4.4 -> 4.5
Date: Thu, 13 May 2021 15:00:41 +0000
Message-ID: <122842.patch.19c1af43b2d2@nixpkgs.nixlore.dev>
In-Reply-To: <122842@nixpkgs.nixlore.dev>
References: <122842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122842/commits/19c1af43b2d2da1097328fca665ca3e6b04983a4
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/copper/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/copper/default.nix b/pkgs/development/compilers/copper/default.nix
index dd6af73547af..83785586eaf5 100644
--- a/pkgs/development/compilers/copper/default.nix
+++ b/pkgs/development/compilers/copper/default.nix
@@ -4,15 +4,17 @@
 }:
 stdenv.mkDerivation rec {
   pname = "copper";
-  version = "4.4";
+  version = "4.5";
+
   src = fetchurl {
     url = "https://tibleiz.net/download/copper-${version}-src.tar.gz";
-    sha256 = "1nf0bw143rjhd019yms3k6k531rahl8anidwh6bif0gm7cngfwfw";
+    sha256 = "133xavmpi8si9pybx57knpx7wvx59bpr7gvr8gwilcn9gs5g7yhj";
   };
   buildInputs = [
     libffi
   ];
   postPatch = ''
+    substituteInPlace Makefile --replace "CC=gcc" "CC?=gcc"
     substituteInPlace Makefile --replace "-s scripts/" "scripts/"
     patchShebangs .
   '';
@@ -27,6 +29,7 @@ stdenv.mkDerivation rec {
     description = "Simple imperative language, statically typed with type inference and genericity";
     homepage = "https://tibleiz.net/copper/";
     license = licenses.bsd2;
+    broken = stdenv.isDarwin;
     platforms = platforms.x86_64;
   };
 }
