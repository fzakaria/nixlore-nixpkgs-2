From: "Tobias Fischbach" <netforce-explorer-dev@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Pkg-config allows access of value in configureFlags. Now its time to tidy up the git commits.
Date: Sat, 14 Aug 2021 19:06:31 +0000
Message-ID: <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
In-Reply-To: <134067@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067/commits/91a60cfdbf77a46c85fc721a7f34ef934158b513
X-GitHub-Login: NetForceExplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/grace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
index 8bdd0a0d5a37..4f1cde59f147 100644
--- a/pkgs/tools/graphics/grace/default.nix
+++ b/pkgs/tools/graphics/grace/default.nix
@@ -14,6 +14,7 @@
 , libXp
 , libXpm
 , libXt
+, pkg-config
 }:
 
 stdenv.mkDerivation rec {
@@ -24,6 +25,7 @@ stdenv.mkDerivation rec {
     sha256 = "751ab9917ed0f6232073c193aba74046037e185d73b77bab0f5af3e3ff1da2ac";
   };
 
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     coreutils
     motif
@@ -45,8 +47,6 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = [ "-Wno-format-security" ]
     ++ lib.optionals stdenv.cc.isClang [ "-Wno-implicit-function-declaration" "-O1" ];
 
-  preConfigure = ''configureFlags="$configureFlags --enable-grace-home=$out"'';
-
   configureFlags = [
     "--disable-debug"
     "--with-bundled-t1lib=yes"
