From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdivsufsort: fix cross-compilation
Date: Tue, 01 Aug 2023 15:27:25 +0000
Message-ID: <246588.patch.7d3332ec5788@nixpkgs.nixlore.dev>
In-Reply-To: <246588@nixpkgs.nixlore.dev>
References: <246588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246588/commits/7d3332ec57888a544b70de447db4b26da0579230
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue before: malloc not found on architecture

Adding cmake fixed this for me.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/libdivsufsort/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdivsufsort/default.nix b/pkgs/development/libraries/libdivsufsort/default.nix
index 91b320826606..ae80f309d6a8 100644
--- a/pkgs/development/libraries/libdivsufsort/default.nix
+++ b/pkgs/development/libraries/libdivsufsort/default.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, fetchurl}:
+{lib, stdenv, fetchurl, cmake}:
 
 stdenv.mkDerivation rec {
   pname = "libdivsufsort";
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "1g0q40vb2k689bpasa914yi8sjsmih04017mw20zaqqpxa32rh2m";
   };
 
+  nativeBuildInputs = [ cmake ];
+
   meta = {
     homepage = "https://github.com/y-256/libdivsufsort";
     license = lib.licenses.mit;
