From: "Babbaj" <babbaj45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbenchmark: fix pkg-config file
Date: Mon, 22 Aug 2022 05:16:10 +0000
Message-ID: <187825.patch.4d548952163d@nixpkgs.nixlore.dev>
In-Reply-To: <187825@nixpkgs.nixlore.dev>
References: <187825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187825/commits/4d548952163d5318fd579e1c8e06d456527f28a7
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gbenchmark/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gbenchmark/default.nix b/pkgs/development/libraries/gbenchmark/default.nix
index fc356d6f0034..00e259890865 100644
--- a/pkgs/development/libraries/gbenchmark/default.nix
+++ b/pkgs/development/libraries/gbenchmark/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, gtest }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, gtest }:
 
 stdenv.mkDerivation rec {
   pname = "gbenchmark";
@@ -13,6 +13,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/google/benchmark/commit/2a78e8cbe9b104834d96c78ccc9f9513a29f8c71.patch";
+      sha256 = "sha256-Y4OhSi3ceXgpUvYJUJ3NJBFN51j8gEg9AcyXBNtcIRo=";
+    })
+  ];
+
   postPatch = ''
     cp -r ${gtest.src} googletest
     chmod -R u+w googletest
