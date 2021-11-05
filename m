From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] gst_all_1.gstreamer: Switch to makeWrapperAuto
Date: Fri, 05 Nov 2021 09:15:14 +0000
Message-ID: <144722.patch.aaebb972877a@nixpkgs.nixlore.dev>
In-Reply-To: <144722@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722/commits/aaebb972877a4e7963aa02a07026483e2059cd4d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/gstreamer/core/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index b358b5cf78b7..041ca367c729 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -94,6 +94,10 @@ stdenv.mkDerivation rec {
       scripts/extract-release-date-from-doap-file.py
   '';
 
+  # TODO: Replace this with some magic of makeWrapperAuto
+  wrapPrograms = [
+    "$dev/bin/*"
+  ];
   postInstall = ''
     for prog in "$dev/bin/"*; do
         # We can't use --suffix here due to quoting so we craft the export command by hand
@@ -104,6 +108,14 @@ stdenv.mkDerivation rec {
   preFixup = ''
     moveToOutput "share/bash-completion" "$dev"
   '';
+  preConfigure = makeWrapperAuto.combineWrappersInfo {
+    inherit buildInputs propagatedBuildInputs;
+    envInfo = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = [
+        "@out@/lib/gstreamer-1.0"
+      ];
+    };
+  };
 
   setupHook = ./setup-hook.sh;
 
