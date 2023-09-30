From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fs-uae-launcher: allow side loading of fs-uae-device-helper to fix the detection of mouse and joystick devices
Date: Sat, 30 Sep 2023 16:00:26 +0000
Message-ID: <258219.patch.3b674351c22d@nixpkgs.nixlore.dev>
In-Reply-To: <258219@nixpkgs.nixlore.dev>
References: <258219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258219/commits/3b674351c22d1e5bf9e0f7ef3bf4d2c6bde46d2d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc314535bec03ad321acb04f74beed30d6fc1f72)
---
 pkgs/applications/emulators/fs-uae/launcher.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/fs-uae/launcher.nix b/pkgs/applications/emulators/fs-uae/launcher.nix
index 045a7e09130e..244b5c773039 100644
--- a/pkgs/applications/emulators/fs-uae/launcher.nix
+++ b/pkgs/applications/emulators/fs-uae/launcher.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     # fs-uae-launcher search side by side for fs-uae
     # see $src/fsgs/plugins/pluginexecutablefinder.py#find_executable
     ln -s ${fsuae}/bin/fs-uae $out/bin
+    ln -s ${fsuae}/bin/fs-uae-device-helper $out/bin
   '';
 
   meta = {
