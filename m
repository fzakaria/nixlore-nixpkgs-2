From: "Jason Miller" <jcmiller@pdtpartners.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cudaNames -> cudaMicroarchitectureNames
Date: Fri, 09 Dec 2022 18:44:23 +0000
Message-ID: <205351.patch.445aa8206d83@nixpkgs.nixlore.dev>
In-Reply-To: <205351@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351/commits/445aa8206d836285cb17e24ddfa850a8ddf5e907
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/flags.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
index e692a9aa4a5c..190d72d67d17 100644
--- a/pkgs/development/compilers/cudatoolkit/flags.nix
+++ b/pkgs/development/compilers/cudatoolkit/flags.nix
@@ -33,7 +33,7 @@ let
 
   };
 
-  cudaNames = {
+  cudaMicroarchitectureNames = {
     "3" = "Kepler";
     "5" = "Maxwell";
     "6" = "Pascal";
@@ -54,7 +54,7 @@ let
   cudaPTXArchs = archMapper "compute" cudaRealCapabilities;
   cudaArchs = cudaRealArchs ++ [ (lib.last cudaPTXArchs) ];
 
-  cudaArchNames = lib.unique (map (v: cudaNames.${lib.versions.major v}) cudaRealCapabilities);
+  cudaArchNames = lib.unique (map (v: cudaMicroarchitectureNames.${lib.versions.major v}) cudaRealCapabilities);
   cudaCapabilities = cudaRealCapabilities ++ lib.optional (config.cudaForwardCompat or true) capabilitiesForward;
   cudaGencode = gencodeMapper "sm" cudaRealCapabilities ++ lib.optionals (config.cudaForwardCompat or true) (gencodeMapper "compute" [ (lib.last cudaPTXArchs) ]);
 
