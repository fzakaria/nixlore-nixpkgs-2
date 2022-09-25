From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gnome.nixos-gsettings-override: Make compilation strict
Date: Sun, 25 Sep 2022 23:00:15 +0000
Message-ID: <192969.patch.35e033d416a5@nixpkgs.nixlore.dev>
In-Reply-To: <192969@nixpkgs.nixlore.dev>
References: <192969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192969/commits/35e033d416a512c0a5406ef76b4fe96a1f2e564a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise people will just miss errors in their overrides and be confused why they do not work.
---
 pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix b/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix
index 3110fc7939bb..e75e2eb1e887 100644
--- a/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix
+++ b/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix
@@ -51,5 +51,5 @@ runCommand "gnome-gsettings-overrides" { preferLocalBuild = true; } ''
   ${gsettingsOverrides}
   EOF
 
-  ${glib.dev}/bin/glib-compile-schemas "$schema_dir"
+  ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
 ''
