From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] Revert "weblate: move setting of GI_TYPELIB_PATH into package"
Date: Fri, 22 Apr 2022 14:03:23 +0000
Message-ID: <169797.patch.c0d78a212b3f@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/c0d78a212b3f13bd441c983b6b1c0a9384dde7ce
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ad4f421f8ee0156badef6ba2181b3bd03fe17b73.
---
 nixos/modules/services/web-apps/weblate.nix |  1 +
 pkgs/servers/web-apps/weblate/default.nix   | 16 +---------------
 2 files changed, 2 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index 47c708619756..268ae1738a4c 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -104,6 +104,7 @@ let
   environment = {
     PYTHONPATH = "${settings_py}";
     DJANGO_SETTINGS_MODULE = "settings";
+    GI_TYPELIB_PATH = "${pkgs.pango.out}/lib/girepository-1.0:${pkgs.harfbuzz}/lib/girepository-1.0";
   };
   weblate-env = pkgs.writeShellScriptBin
     "weblate-env"
diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
index 1f4846ef5e40..4657daa5f47b 100644
--- a/pkgs/servers/web-apps/weblate/default.nix
+++ b/pkgs/servers/web-apps/weblate/default.nix
@@ -4,10 +4,6 @@
 , gettext
 , isocodes
 , xorg
-, wrapGAppsNoGuiHook
-, gobject-introspection
-, pango
-, harfbuzz
 , makeWrapper
 , gitSVN
 , git-review
@@ -76,18 +72,8 @@
     }
   );
 
-  buildInputs = [
-    pango
-    harfbuzz
-  ];
-
-  nativeBuildInputs = [
-    wrapGAppsNoGuiHook
-    gobject-introspection
-  ];
-
   postFixup = let
-  path = lib.makeBinPath [
+    path = lib.makeBinPath [
       gitSVN
 
       #optional
