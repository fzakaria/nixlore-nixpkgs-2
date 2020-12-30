From: "Pontus Stenetorp" <pontus@stenetorp.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fdm: modernised syntax
Date: Wed, 30 Dec 2020 07:05:10 +0000
Message-ID: <107945.patch.a4e95b70f21c@nixpkgs.nixlore.dev>
In-Reply-To: <107945@nixpkgs.nixlore.dev>
References: <107945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107945/commits/a4e95b70f21c685597f7b753394fed78bf35bf40
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/fdm/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/networking/fdm/default.nix b/pkgs/tools/networking/fdm/default.nix
index 1c3d69f9cb48..cb5a781f5efa 100644
--- a/pkgs/tools/networking/fdm/default.nix
+++ b/pkgs/tools/networking/fdm/default.nix
@@ -1,19 +1,13 @@
 { stdenv, fetchFromGitHub, autoreconfHook, openssl, tdb, zlib, flex, bison }:
 
-let
-
-  baseName = "fdm";
+stdenv.mkDerivation rec {
+  pname = "fdm";
   version = "2.0";
 
-in
-
-stdenv.mkDerivation {
-  name = "${baseName}-${version}";
-
   src = fetchFromGitHub {
     owner = "nicm";
-    repo = baseName;
-    rev = "370b04f165b0bb2989be378bb7e66b14f042d3f9";
+    repo = pname;
+    rev = version;
     sha256 = "0j2n271ni5wslgjq1f4zgz1nsvqjf895dxy3ij5c904bbp8ckcwq";
   };
 
