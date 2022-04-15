From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] cudaPackages.cudnn: remove the propagated cudatoolkit
Date: Fri, 15 Apr 2022 03:42:03 +0000
Message-ID: <168748.patch.c501e5f0454d@nixpkgs.nixlore.dev>
In-Reply-To: <168748@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748/commits/c501e5f0454d6f201c29b89152e4aa6bb8f2a893
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/cudnn/generic.nix | 7 -------
 pkgs/games/katago/default.nix                             | 1 +
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index 43087d64a4f4..a01c3b033558 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -81,13 +81,6 @@ in stdenv.mkDerivation {
     done
   '';
 
-  propagatedBuildInputs = [
-    # FIXME: we can and should decouple cudnn from runfile-based cudatoolkit
-    # ...leaving this in propagated inputs just to avoid breaking downstream
-    # derivations right now
-    cudaPackages.cudatoolkit
-  ];
-
   passthru = {
     cudatoolkit = lib.warn "cudnn.cudatoolkit passthru attribute is deprecated: use cudaPackages" cudaPackages.cudatoolkit;
     inherit cudaPackages;
diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
index 6328b3f9bc82..a3d7ed5cba9d 100644
--- a/pkgs/games/katago/default.nix
+++ b/pkgs/games/katago/default.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation rec {
     eigen
   ] ++ lib.optionals (enableGPU && enableCuda) [
     cudaPackages.cudnn
+    cudaPackages.cudatoolkit
     mesa.drivers
   ] ++ lib.optionals (enableGPU && !enableCuda) [
     opencl-headers
