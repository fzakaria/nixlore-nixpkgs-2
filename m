From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/61] gloo enable mpi
Date: Mon, 30 Jan 2023 10:02:14 +0000
Message-ID: <213532.patch.50910b63b7b9@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/50910b63b7b978d7603535c9a609ef1db399944d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/gloo/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/science/math/gloo/default.nix b/pkgs/development/libraries/science/math/gloo/default.nix
index 5c913c062918..198aed2a242d 100644
--- a/pkgs/development/libraries/science/math/gloo/default.nix
+++ b/pkgs/development/libraries/science/math/gloo/default.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation rec {
     mpi
   ];
 
+  cmakeFlags = [
+    # MPI is needed for flashlight
+    "-DUSE_MPI=ON"
+  ];
+
   meta = {
     homepage = "https://github.com/facebookincubator/gloo";
     description = "Collective communications library with various primitives for multi-machine training";
