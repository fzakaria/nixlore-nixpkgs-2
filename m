From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] prismlauncher: expose parameters of unwrapped package
Date: Thu, 04 May 2023 15:27:10 +0000
Message-ID: <229918.patch.e17bf7b2723b@nixpkgs.nixlore.dev>
In-Reply-To: <229918@nixpkgs.nixlore.dev>
References: <229918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229918/commits/e17bf7b2723b4ebfb200473b6bc56b2abac271ba
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/games/prismlauncher/wrapper.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
index 38480961f135..57d85f4800d3 100644
--- a/pkgs/games/prismlauncher/wrapper.nix
+++ b/pkgs/games/prismlauncher/wrapper.nix
@@ -13,15 +13,16 @@
 , openal
 , jdk8
 , jdk17
-, jdks ? [ jdk17 jdk8 ]
 , gamemode
+
+, msaClientID ? null
 , gamemodeSupport ? true
+, jdks ? [ jdk17 jdk8 ]
 , additionalLibs ? [ ]
 }:
 let
   prismlauncherFinal = prismlauncher-unwrapped.override {
-    inherit gamemodeSupport;
-    inherit gamemode;
+    inherit msaClientID gamemodeSupport;
   };
 in
 symlinkJoin {
