From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/61] gloo: add mpi
Date: Mon, 30 Jan 2023 10:02:12 +0000
Message-ID: <213532.patch.be99a3ef92f0@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/be99a3ef92f0b09f51f321287ac0f498f8491c9a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/gloo/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/science/math/gloo/default.nix b/pkgs/development/libraries/science/math/gloo/default.nix
index 3890dfaad253..b543ef5c6812 100644
--- a/pkgs/development/libraries/science/math/gloo/default.nix
+++ b/pkgs/development/libraries/science/math/gloo/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , cmake
+, mpi
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +21,10 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
+  buildInputs = [
+    mpi
+  ];
+
   meta = {
     homepage = "https://github.com/facebookincubator/gloo";
     description = "Collective communications library with various primitives for multi-machine training";
