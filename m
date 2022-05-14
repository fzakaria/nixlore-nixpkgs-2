From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tntnet: 2.2.1 -> unstable-2021-03-29
Date: Sat, 14 May 2022 04:32:52 +0000
Message-ID: <172976.patch.67b50087b023@nixpkgs.nixlore.dev>
In-Reply-To: <172976@nixpkgs.nixlore.dev>
References: <172976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172976/commits/67b50087b023789221d91282ab9c8a09fc5a6bc4
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tntnet/default.nix | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/tntnet/default.nix b/pkgs/development/libraries/tntnet/default.nix
index a80b923e2358..4497d85a1aac 100644
--- a/pkgs/development/libraries/tntnet/default.nix
+++ b/pkgs/development/libraries/tntnet/default.nix
@@ -1,20 +1,30 @@
-{ lib, stdenv, fetchurl, cxxtools, zlib, openssl, zip }:
+{ lib, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, cxxtools
+, openssl
+, zip
+, zlib
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tntnet";
-  version = "2.2.1";
+  version = "unstable-2021-03-29";
 
-  src = fetchurl {
-    url = "http://www.tntnet.org/download/${pname}-${version}.tar.gz";
-    sha256 = "08bmak9mpbamwwl3h9p8x5qzwqlm9g3jh70y0ml5hk7hiv870cf8";
+  src = fetchFromGitHub {
+    owner = "maekitalo";
+    repo = "tntnet";
+    rev = "725bc4dffea94525e6722c625bb6720e4bb470a0";
+    hash = "sha256-GaCodhg7GKK2qKolQJ+RxlhUuAKOYcrtrNjvFx9k+KA=";
   };
 
-  buildInputs = [ cxxtools zlib openssl zip ];
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ cxxtools openssl zip zlib ];
 
   enableParallelBuilding = true;
 
   meta = with lib; {
-    homepage = "http://www.tntnet.org/tntnet.html";
+    homepage = "https://github.com/maekitalo/tntnet";
     description = "Web server which allows users to develop web applications using C++";
     platforms = platforms.linux ;
     license = licenses.lgpl21;
