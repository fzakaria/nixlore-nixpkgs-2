From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cinnamon.cinnamon-gsettings-overrides: Make compilation strict
Date: Sun, 25 Sep 2022 23:00:17 +0000
Message-ID: <192969.patch.5e408af4de6c@nixpkgs.nixlore.dev>
In-Reply-To: <192969@nixpkgs.nixlore.dev>
References: <192969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192969/commits/5e408af4de6cd0cc296467e2638db21360157df8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise people will just miss errors in their overrides and be confused why they do not work.
---
 pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix b/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix
index 8795f1b918f0..a8d46d578996 100644
--- a/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix
@@ -56,5 +56,5 @@ runCommand "cinnamon-gsettings-overrides" { preferLocalBuild = true; }
     ${extraGSettingsOverrides}
     EOF
 
-    ${glib.dev}/bin/glib-compile-schemas "$schema_dir"
+    ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
   ''
