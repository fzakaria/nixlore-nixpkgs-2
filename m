From: "Evangelos Paterakis" <evan@geopjr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] crystal: include pcre even on pcre2 builds
Date: Sat, 15 Apr 2023 23:33:35 +0000
Message-ID: <226371.patch.70cc7966aa62@nixpkgs.nixlore.dev>
In-Reply-To: <226371@nixpkgs.nixlore.dev>
References: <226371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226371/commits/70cc7966aa62905e6b8f06b1503fb6fe2261fdfc
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 914483656a0e..e51e1e27dd37 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -74,6 +74,7 @@ let
 
   commonBuildInputs = extraBuildInputs: [
     boehmgc
+    pcre
     pcre2
     libevent
     libyaml
@@ -266,14 +267,13 @@ rec {
     version = "1.2.2";
     sha256 = "sha256-nyOXhsutVBRdtJlJHe2dALl//BUXD1JeeQPgHU4SwiU=";
     binary = binaryCrystal_1_2;
-    extraBuildInputs = [ libatomic_ops pcre ];
+    extraBuildInputs = [ libatomic_ops ];
   };
 
   crystal_1_7 = generic {
     version = "1.7.3";
     sha256 = "sha256-ULhLGHRIZbsKhaMvNhc+W74BwNgfEjHcMnVNApWY+EE=";
     binary = binaryCrystal_1_2;
-    extraBuildInputs = [ pcre ];
   };
 
   crystal_1_8 = generic {
