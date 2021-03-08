From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ethminer: do not propagate clang flags to nvcc
Date: Mon, 08 Mar 2021 04:35:33 +0000
Message-ID: <115379.patch.d13a1749d6b1@nixpkgs.nixlore.dev>
In-Reply-To: <115379@nixpkgs.nixlore.dev>
References: <115379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115379/commits/d13a1749d6b116665c9f2d45c1a6797423aaeb16
X-GitHub-Login: DarthPJB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ethminer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
index 7d2cb5c7ff2c..0d22e4fa20ce 100644
--- a/pkgs/tools/misc/ethminer/default.nix
+++ b/pkgs/tools/misc/ethminer/default.nix
@@ -41,6 +41,7 @@ in stdenv.mkDerivation rec {
     "-DAPICORE=ON"
     "-DETHDBUS=OFF"
     "-DCMAKE_BUILD_TYPE=Release"
+    "-DCUDA_PROPAGATE_HOST_FLAGS=off"
   ];
 
   nativeBuildInputs = [
