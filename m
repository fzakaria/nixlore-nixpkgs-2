From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prismlauncher: add mesa-demos to PATH
Date: Mon, 19 Jun 2023 20:31:06 +0000
Message-ID: <238645.patch.4b124263f4f8@nixpkgs.nixlore.dev>
In-Reply-To: <238645@nixpkgs.nixlore.dev>
References: <238645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238645/commits/4b124263f4f858eb319747b37169f42a703d2def
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prism Launcher uses glxinfo to query GPU information.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/games/prismlauncher/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
index f54630e8c054..7a56be534307 100644
--- a/pkgs/games/prismlauncher/wrapper.nix
+++ b/pkgs/games/prismlauncher/wrapper.nix
@@ -15,6 +15,7 @@
 , jdk17
 , gamemode
 , flite
+, mesa-demos
 
 , msaClientID ? null
 , gamemodeSupport ? stdenv.isLinux
@@ -69,6 +70,7 @@ symlinkJoin {
 
       programs = [
         xorg.xrandr
+        mesa-demos  # need glxinfo
       ]
       ++ additionalPrograms;
 
