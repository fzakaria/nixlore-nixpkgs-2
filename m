From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flamerobin: replace firebird (server) dependency with firebird-client-lib
Date: Fri, 02 Sep 2022 18:46:05 +0000
Message-ID: <189495.patch.bd38dce0c934@nixpkgs.nixlore.dev>
In-Reply-To: <189495@nixpkgs.nixlore.dev>
References: <189495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189495/commits/bd38dce0c9341a4926a020ce30d0c6e2714b35f9
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/flamerobin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/flamerobin/default.nix b/pkgs/applications/misc/flamerobin/default.nix
index 8178288ba56e..2d6603aeb1c5 100644
--- a/pkgs/applications/misc/flamerobin/default.nix
+++ b/pkgs/applications/misc/flamerobin/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, wxGTK30, boost, firebird }:
+{ lib, stdenv, fetchFromGitHub, wxGTK30, boost, firebird-client-lib }:
 
 stdenv.mkDerivation rec {
   version = "0.9.3.1";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  buildInputs = [ wxGTK30 boost firebird ];
+  buildInputs = [ wxGTK30 boost firebird-client-lib ];
 
   preBuild = ''
     sed -i 's/CXXFLAGS = -g -O2/CXXFLAGS = -g -O2 -nostartfiles/' Makefile
