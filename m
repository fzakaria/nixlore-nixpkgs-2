From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proj: 9.0.0 -> 9.0.1
Date: Wed, 15 Jun 2022 21:18:01 +0000
Message-ID: <177801.patch.7f0663296171@nixpkgs.nixlore.dev>
In-Reply-To: <177801@nixpkgs.nixlore.dev>
References: <177801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177801/commits/7f066329617158a244ebe3134fbc638136d63ca7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OSGeo/PROJ/releases/tag/9.0.1
---
 pkgs/development/libraries/proj/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index a5a19dc9db2e..f22d53e38cd5 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -9,17 +9,18 @@
 , curl
 , gtest
 , nlohmann_json
+, python3
 }:
 
 stdenv.mkDerivation rec {
   pname = "proj";
-  version = "9.0.0";
+  version = "9.0.1";
 
   src = fetchFromGitHub {
     owner = "OSGeo";
     repo = "PROJ";
     rev = version;
-    sha256 = "sha256-zMP+WzC65BFz8g8mF5t7toqxmxCJePysd6WJuqpe8yg=";
+    sha256 = "sha256-Rjdt4Ud6du153ZyHWFtQUEEq95mIb8cIFFjiIHd6JVo=";
   };
 
   outputs = [ "out" "dev" ];
@@ -49,6 +50,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  passthru.tests = {
+    python = python3.pkgs.pyproj;
+  };
+
   meta = with lib; {
     description = "Cartographic Projections Library";
     homepage = "https://proj.org/";
