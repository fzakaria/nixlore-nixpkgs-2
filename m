From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/61] flashlight_0_3: add gloo
Date: Mon, 30 Jan 2023 10:02:09 +0000
Message-ID: <213532.patch.d5e1424ed8eb@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/d5e1424ed8eb0f5d20c3c3cd48dfe4fb92f7dc27
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/flashlight/0_3.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/0_3.nix b/pkgs/development/libraries/science/math/flashlight/0_3.nix
index b683a46b3848..0e86a7efdbdc 100644
--- a/pkgs/development/libraries/science/math/flashlight/0_3.nix
+++ b/pkgs/development/libraries/science/math/flashlight/0_3.nix
@@ -13,7 +13,7 @@
 , cudaPackages
 , cudatoolkit
 , dnnl
-#, gloo
+, gloo
 , cudaSupport ? false # GPU backend
 , cudnnSupport ? false # GPU backend
 , mklSupport ? false # CPU backend
@@ -72,9 +72,9 @@ stdenv.mkDerivation rec {
     dnnl
   ]) ++ (lib.optionals (backendOption == "CPU" && oneDNNSupport) [
     oneDNN
-  ])/* TODO? ++ (lib.optionals (backendOption == "CPU" && distributedOption) [
+  ]) ++ (lib.optionals (backendOption == "CPU" && distributedOption) [
     gloo
-  ])*/;
+  ]);
 
   # workaround for https://github.com/NixOS/nixpkgs/issues/213585
   # cmake would replace "/opt" with "/var/empty" in
