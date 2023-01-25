From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] winePackages.{unstable,staging,wayland}: 7.22 -> 8.0
Date: Wed, 25 Jan 2023 17:46:09 +0000
Message-ID: <212645.patch.003b4c59d46a@nixpkgs.nixlore.dev>
In-Reply-To: <212645@nixpkgs.nixlore.dev>
References: <212645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212645/commits/003b4c59d46aac016af4707ade0bcf26d9809890
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/sources.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index 3374ecc66f5c..7a06e68149f8 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -73,9 +73,9 @@ in rec {
 
   unstable = fetchurl rec {
     # NOTE: Don't forget to change the SHA256 for staging as well.
-    version = "7.22";
-    url = "https://dl.winehq.org/wine/source/7.x/wine-${version}.tar.xz";
-    sha256 = "sha256-HyrDss32bEm/FFtD56PzDm2BdtCuSYBWyQP++KbM/Do=";
+    version = "8.0";
+    url = "https://dl.winehq.org/wine/source/8.0/wine-${version}.tar.xz";
+    sha256 = "sha256-AnLCCTj4chrkUQr6qLNgN0V91XZh5NZkIxB5uekceS4=";
     inherit (stable) gecko32 gecko64 patches;
 
     mono = fetchurl rec {
@@ -105,7 +105,7 @@ in rec {
   staging = fetchFromGitHub rec {
     # https://github.com/wine-staging/wine-staging/releases
     inherit (unstable) version;
-    sha256 = "sha256-08hWoc+jxSI28DkwK62LMSHGgpSpi1WjTvJsSltj8FU=";
+    sha256 = "sha256-AZVDcwgnF8m+h/jyWSMCLOAWN34sqnhTu2HnJoNyCYc=";
     owner = "wine-staging";
     repo = "wine-staging";
     rev = "v${version}";
@@ -115,12 +115,12 @@ in rec {
 
   wayland = fetchFromGitLab rec {
     # https://gitlab.collabora.com/alf/wine/-/tree/wayland
-    version = "7.22";
-    sha256 = "sha256-jg36b7rsqIgCFLN2vDBUipe/+uIln07GlFn8zvm0N9Y=";
+    version = "8.0";
+    sha256 = "sha256-whRnm21UyKZ4AQufNmctzivISVobnCeidmpYz65vlyk=";
     domain = "gitlab.collabora.com";
     owner = "alf";
     repo = "wine";
-    rev = "20d86f34a066657048610803e7143232efa6c0d3";
+    rev = "2f80bd757739f2dd8da41abceae6b87d2c568152";
 
     inherit (unstable) gecko32 gecko64;
 
