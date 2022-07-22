From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] alire: Fix editorconfig errors.
Date: Fri, 22 Jul 2022 03:28:37 +0000
Message-ID: <182418.patch.b9d11631f857@nixpkgs.nixlore.dev>
In-Reply-To: <182418@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418/commits/b9d11631f85742c2292ea05bea66a0a8e54ebf4d
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethin Probst <harlydavidsen@gmail.com>
---
 pkgs/development/tools/alire/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
index e646ec23444b..cb7c4182c3e0 100644
--- a/pkgs/development/tools/alire/default.nix
+++ b/pkgs/development/tools/alire/default.nix
@@ -17,17 +17,13 @@ stdenv.mkDerivation {
 
   buildPhase = ''
     runHook preBuild
-    
     gprbuild -j0 -P alr_env
-    
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    
     gprinstall --mode=usage -P alr_env -p -r --prefix=$out
-    
     runHook postInstall
   '';
 
