From: "Lithimlin" <jeuler@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inter: add font type option
Date: Fri, 21 May 2021 12:42:50 +0000
Message-ID: <123894.patch.bee5170e3b2d@nixpkgs.nixlore.dev>
In-Reply-To: <123894@nixpkgs.nixlore.dev>
References: <123894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123894/commits/bee5170e3b2d4c2f360b86fb8bb5acac7a4fbaf6
X-GitHub-Login: Lithimlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add possibility to choose font type to install.
some applications may need truetype fonts instead of opentype.
---
 pkgs/data/fonts/inter/default.nix | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/inter/default.nix b/pkgs/data/fonts/inter/default.nix
index 00117840cd54..f3c1a68c736c 100644
--- a/pkgs/data/fonts/inter/default.nix
+++ b/pkgs/data/fonts/inter/default.nix
@@ -2,17 +2,39 @@
 
 let
   version = "3.18";
+  exts = {
+    "opentype" = ".otf";
+    "truetype" = ".ttf";
+  };
+  hashes = {
+    "opentype" = "sha256-+wbN1vSS8v1Z1VIfDNeY9DB8Kr6v7UnFg37EPPAD7wI=";
+    "truetype" = "1an10lnp2pvd1syh9j6rmgwy9fxjz9m3fm2i3g93hghkv5p5r0kc";
+  };
+
+in
+
+{ # select a font type to install.
+  # Default is opentype with file extension '.otf'
+  type ? "opentype"
+}:
+
+assert builtins.hasAttr type exts;
+assert builtins.hasAttr type hashes;
+
+let
+  ext = builtins.getAttr type exts;
+  sha256 = builtins.getAttr type hashes;
 in fetchzip {
-  name = "inter-${version}";
+  name = "inter-${version}-${type}";
 
   url = "https://github.com/rsms/inter/releases/download/v${version}/Inter-${version}.zip";
 
   postFetch = ''
-    mkdir -p $out/share/fonts/opentype
-    unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype
+    mkdir -p $out/share/fonts/${type}
+    unzip -j $downloadedFile \*${ext} -d $out/share/fonts/${type}
   '';
 
-  sha256 = "sha256-+wbN1vSS8v1Z1VIfDNeY9DB8Kr6v7UnFg37EPPAD7wI=";
+  inherit sha256;
 
   meta = with lib; {
     homepage = "https://rsms.me/inter/";
