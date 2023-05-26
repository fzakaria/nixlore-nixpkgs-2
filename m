From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] prismlauncher: expose parameters of unwrapped package
Date: Fri, 26 May 2023 00:48:29 +0000
Message-ID: <234104.patch.dc1da159ed80@nixpkgs.nixlore.dev>
In-Reply-To: <234104@nixpkgs.nixlore.dev>
References: <234104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234104/commits/dc1da159ed804346c28c35a2134f720d6c346c1b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit e17bf7b2723b4ebfb200473b6bc56b2abac271ba)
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
