From: "Jamal Fanaian" <jamal@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update based on recommendations
Date: Mon, 09 Nov 2020 23:37:56 +0000
Message-ID: <103244.patch.1cbb68e6dc8c@nixpkgs.nixlore.dev>
In-Reply-To: <103244@nixpkgs.nixlore.dev>
References: <103244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103244/commits/1cbb68e6dc8cb4e23e345977bc388acc8e4ad9a9
X-GitHub-Login: jamal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gp-saml-gui/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
index eccb224bf57c..d15cd370358f 100644
--- a/pkgs/tools/networking/gp-saml-gui/default.nix
+++ b/pkgs/tools/networking/gp-saml-gui/default.nix
@@ -3,7 +3,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gp-saml-gui";
-  version = "c557c32ce9429fec2d7054f63195b30b97cba47d";
+  version = "2020-10-13";
 
   src = fetchFromGitHub {
     owner = "dlenski";
@@ -13,9 +13,7 @@ python3Packages.buildPythonApplication rec {
   };
 
   nativeBuildInputs = [ wrapGAppsHook webkitgtk gobject-introspection ];
-  buildInputs = [
-    gtk3 glib-networking
-  ];
+  buildInputs = [ gtk3 glib-networking ];
 
   propagatedBuildInputs = with python3Packages; [ requests pygobject3 ];
 
