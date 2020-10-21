From: "Antoine R. Dumont (@ardumont)" <ardumont@softwareheritage.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediatomb: Allow users to customize duktape/js script imports
Date: Wed, 21 Oct 2020 23:01:48 +0000
Message-ID: <101296.patch.d722be7b492e@nixpkgs.nixlore.dev>
In-Reply-To: <101296@nixpkgs.nixlore.dev>
References: <101296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101296/commits/d722be7b492e65cbdeef378ab25c4a82739de0b5
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With no customization, the default behavior is kept (virtual-layout using the
builtin engine with the default import.js provided by gerbera).

This allows user to develop and provide their own list of customized
duktape/javascript scripts [1]

[1] http://docs.gerbera.io/en/latest/scripting.html
---
 nixos/modules/services/misc/mediatomb.nix | 24 ++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
index a19b73889ce4..58e88b210732 100644
--- a/nixos/modules/services/misc/mediatomb.nix
+++ b/nixos/modules/services/misc/mediatomb.nix
@@ -65,6 +65,14 @@ let
     </transcoding>
 '';
 
+  virtualLayout =
+    let toCustomImportScript = import-script-path: "<import-script>${import-script-path}</import-script>\n";
+    in if ((builtins.length cfg.customImportJS) > 0) then ''
+        <virtual-layout type="js">${concatMapStrings toCustomImportScript cfg.customImportJS}</virtual-layout>
+      '' else ''
+        <virtual-layout type="builtin"><import-script>${pkg}/share/${name}/js/import.js</import-script></virtual-layout>
+      '';
+
   configText = optionalString (! cfg.customCfg) ''
 <?xml version="1.0" encoding="UTF-8"?>
 <config version="2" xmlns="http://mediatomb.cc/config/2" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://mediatomb.cc/config/2 http://mediatomb.cc/config/2.xsd">
@@ -113,9 +121,7 @@ let
       <scripting script-charset="UTF-8">
         <common-script>${pkg}/share/${name}/js/common.js</common-script>
         <playlist-script>${pkg}/share/${name}/js/playlists.js</playlist-script>
-        <virtual-layout type="builtin">
-          <import-script>${pkg}/share/${name}/js/import.js</import-script>
-        </virtual-layout>
+        ${virtualLayout}
       </scripting>
       <mappings>
         <extension-mimetype ignore-unknown="no">
@@ -335,6 +341,18 @@ in {
         ];
       };
 
+      customImportJS = mkOption {
+        type = with types; listOf path;
+        default = [];
+        description = ''
+          A list of user customized javascript files to import. If unspecified,
+          the default, this uses the default builtin engine.
+        '';
+        example = [
+          ./import.js
+        ];
+      };
+
       customCfg = mkOption {
         type = types.bool;
         default = false;
