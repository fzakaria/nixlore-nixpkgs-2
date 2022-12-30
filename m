From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpir: fix cross compilation
Date: Fri, 30 Dec 2022 05:46:24 +0000
Message-ID: <208319.patch.6ced0e50020f@nixpkgs.nixlore.dev>
In-Reply-To: <208319@nixpkgs.nixlore.dev>
References: <208319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208319/commits/6ced0e50020f5edee1c2205d19185d3981fe5cca
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mpir/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mpir/default.nix b/pkgs/development/libraries/mpir/default.nix
index b7d31066de1a..8ccad867ea89 100644
--- a/pkgs/development/libraries/mpir/default.nix
+++ b/pkgs/development/libraries/mpir/default.nix
@@ -1,9 +1,11 @@
-{ lib, stdenv, fetchurl, m4, which, yasm }:
+{ lib, stdenv, fetchurl, m4, which, yasm, buildPackages }:
 
 stdenv.mkDerivation rec {
   pname = "mpir";
   version = "3.0.0";
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = [ m4 which yasm ];
 
   src = fetchurl {
