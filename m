From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] isl: fix configureFlags
Date: Fri, 19 Nov 2021 22:47:28 +0000
Message-ID: <146693.patch.c1bdc37a8687@nixpkgs.nixlore.dev>
In-Reply-To: <146693@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693/commits/c1bdc37a8687c377649777637c4a3af837df16d7
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/0.20.0.nix  | 1 -
 pkgs/development/libraries/isl/0.24.0.nix  | 1 -
 pkgs/development/libraries/isl/generic.nix | 3 +++
 3 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/isl/0.20.0.nix b/pkgs/development/libraries/isl/0.20.0.nix
index a18f831477a3..414c70b38b45 100644
--- a/pkgs/development/libraries/isl/0.20.0.nix
+++ b/pkgs/development/libraries/isl/0.20.0.nix
@@ -7,7 +7,6 @@ callPackage ./generic.nix rec {
     "https://libisl.sourceforge.io/isl-${version}.tar.xz"
   ];
   sha256 = "1akpgq0rbqbah5517blg2zlnfvjxfcl9cjrfc75nbcx5p2gnlnd5";
-} // {
   configureFlags = [
     "--with-gcc-arch=generic" # don't guess -march=/mtune=
   ];
diff --git a/pkgs/development/libraries/isl/0.24.0.nix b/pkgs/development/libraries/isl/0.24.0.nix
index 156f7768bb5d..3f21a46830b4 100644
--- a/pkgs/development/libraries/isl/0.24.0.nix
+++ b/pkgs/development/libraries/isl/0.24.0.nix
@@ -7,7 +7,6 @@ callPackage ./generic.nix rec {
     "https://libisl.sourceforge.io/isl-${version}.tar.xz"
   ];
   sha256 = "1ak1gq0rbqbah5517blg2zlnfvjxfcl9cjrfc75nbcx5p2gnlnd5";
-} // {
   configureFlags = [
     "--with-gcc-arch=generic" # don't guess -march=/mtune=
   ];
diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 1e5e56ab0520..bf74ab225ba4 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -2,6 +2,7 @@
 , version
 , urls
 , sha256
+, configureFlags ? []
 }:
 
 stdenv.mkDerivation rec {
@@ -14,6 +15,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ gmp ];
 
+  inherit configureFlags;
+
   enableParallelBuilding = true;
 
   meta = {
