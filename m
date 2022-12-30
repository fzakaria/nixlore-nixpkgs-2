From: "Hadi" <hadilashkari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/mobile/androidenv/deploy-androidpackages.nix
Date: Fri, 30 Dec 2022 17:07:31 +0000
Message-ID: <208380.patch.2f06edee4f9d@nixpkgs.nixlore.dev>
In-Reply-To: <208380@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380/commits/2f06edee4f9dd193167b53abd22ea75f2aeee415
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/mobile/androidenv/deploy-androidpackages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
index 96eebe2bc954..521101513ff2 100644
--- a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
+++ b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
@@ -45,9 +45,7 @@ stdenv.mkDerivation ({
     ${patchesInstructions.${package.name}}
   '') packages);
 
-  # We never attempt to strip. This is not required since we're doing binary
-  # deployments. Moreover, some executables that have been patched with patchelf
-  # may not work any longer after they have been stripped.
+  # Some executables that have been patched with patchelf may not work any longer after they have been stripped.
   dontStrip = true;
   dontPatchELF = true;
   dontAutoPatchelf = true;
