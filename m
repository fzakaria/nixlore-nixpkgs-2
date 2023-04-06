From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wootility: 3.5.12 -> 4.5.0
Date: Thu, 06 Apr 2023 21:34:27 +0000
Message-ID: <225053.patch.d9f789ca0b21@nixpkgs.nixlore.dev>
In-Reply-To: <225053@nixpkgs.nixlore.dev>
References: <225053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225053/commits/d9f789ca0b2145e0d214cb8ee94970d23c270079
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wootility/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/wootility/default.nix b/pkgs/tools/misc/wootility/default.nix
index 9ea514712331..ddb3c770e641 100644
--- a/pkgs/tools/misc/wootility/default.nix
+++ b/pkgs/tools/misc/wootility/default.nix
@@ -5,16 +5,14 @@
 , udev
 , wooting-udev-rules
 }:
-let
-  pname = "wootility";
-  version = "3.5.12";
-in
+
 appimageTools.wrapType2 rec {
-  name = "${pname}-${version}";
+  pname = "wootility";
+  version = "4.5.0";
 
   src = fetchurl {
-    url = "https://s3.eu-west-2.amazonaws.com/wooting-update/wootility-linux-latest/wootility-${version}.AppImage";
-    sha256 = "13bhckk25fzq9r9cdsg3yqjd4kn47asqdx8kw0in8iky4ri41vnc";
+    url = "https://s3.eu-west-2.amazonaws.com/wooting-update/wootility-lekker-linux-latest/wootility-lekker-${version}.AppImage";
+    sha256 = "sha256-5V1OpQZk234iKXOlpoXCbWPyixXkrWT8KkrGB92lPro=";
   };
 
   profile = ''
@@ -28,7 +26,7 @@ appimageTools.wrapType2 rec {
       wooting-udev-rules
       xorg.libxkbfile
     ]);
-  extraInstallCommands = "mv $out/bin/{${name},${pname}}";
+  extraInstallCommands = "mv $out/bin/{${pname}-${version},${pname}}";
 
   meta = with lib; {
     homepage = "https://wooting.io/wootility";
