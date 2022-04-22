From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] weblate: move setting of GI_TYPELIB_PATH into package
Date: Fri, 22 Apr 2022 14:03:19 +0000
Message-ID: <169797.patch.ad4f421f8ee0@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/ad4f421f8ee0156badef6ba2181b3bd03fe17b73
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/weblate.nix |  1 -
 pkgs/servers/web-apps/weblate/default.nix   | 22 ++++++++++++++++++++-
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index 695217321991..c2ed218ae2dc 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -106,7 +106,6 @@ let
   environment = {
     PYTHONPATH = "${settings_py}";
     DJANGO_SETTINGS_MODULE = "settings";
-    GI_TYPELIB_PATH = "${pkgs.pango.out}/lib/girepository-1.0:${pkgs.harfbuzz}/lib/girepository-1.0";
   };
   weblate-env = pkgs.writeShellScriptBin
     "weblate-env"
diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
index b55bafc23d5b..ecfebdf9494b 100644
--- a/pkgs/servers/web-apps/weblate/default.nix
+++ b/pkgs/servers/web-apps/weblate/default.nix
@@ -1,4 +1,14 @@
-{ lib, fetchFromGitHub, poetry2nix, gettext, isocodes, xorg }:
+{ lib
+, fetchFromGitHub
+, poetry2nix
+, gettext
+, isocodes
+, xorg
+, wrapGAppsNoGuiHook
+, gobject-introspection
+, pango
+, harfbuzz
+}:
 
 (poetry2nix.mkPoetryApplication {
 
@@ -63,6 +73,16 @@
     }
   );
 
+  buildInputs = [
+    pango
+    harfbuzz
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsNoGuiHook
+    gobject-introspection
+  ];
+
   meta = with lib; {
     description = "Web based translation tool with tight version control integration";
     homepage = https://weblate.org/;
