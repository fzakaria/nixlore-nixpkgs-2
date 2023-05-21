From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] composable_kernel: build on big parallel
Date: Sun, 21 May 2023 08:22:45 +0000
Message-ID: <233179.patch.6c05ba460d70@nixpkgs.nixlore.dev>
In-Reply-To: <233179@nixpkgs.nixlore.dev>
References: <233179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233179/commits/6c05ba460d7016f93f012a10cefa10cc86552a14
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/composable_kernel/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/composable_kernel/default.nix b/pkgs/development/libraries/composable_kernel/default.nix
index 8b0ac955810e..e00af9a9755e 100644
--- a/pkgs/development/libraries/composable_kernel/default.nix
+++ b/pkgs/development/libraries/composable_kernel/default.nix
@@ -76,6 +76,9 @@ let
 
     passthru.updateScript = unstableGitUpdater { };
 
+    # Times out otherwise
+    requiredSystemFeatures = [ "big-parallel" ];
+
     meta = with lib; {
       description = "Performance portable programming model for machine learning tensor operators";
       homepage = "https://github.com/ROCmSoftwarePlatform/composable_kernel";
@@ -89,7 +92,7 @@ let
     cp -a ${ck}/bin/ckProfiler $out
   '';
 in stdenv.mkDerivation {
-  inherit (ck) pname version outputs src passthru meta;
+  inherit (ck) pname version outputs src passthru requiredSystemFeatures meta;
 
   dontUnpack = true;
   dontPatch = true;
