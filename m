From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluffychat: 1.2.0 -> 1.2.10, build from binary
Date: Sat, 25 Mar 2023 19:22:30 +0000
Message-ID: <223117.patch.01b3e4487a56@nixpkgs.nixlore.dev>
In-Reply-To: <223117@nixpkgs.nixlore.dev>
References: <223117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223117/commits/01b3e4487a565e6c39f6351099469e71603368c1
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that this may be a controversial change.
Here is my reasoning:
 - Fluffychat in nixpkgs has been broken since August
   because of reproducibility issues
 - Flutter in general has very bad nondeterminism going on with hashes,
   see https://github.com/NixOS/nixpkgs/issues/211606
 - End users are most likely to care about the programs working. It wasn't working earlier.
   Source builds at least won't break randomly.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../instant-messengers/fluffychat/default.nix | 78 +++++++++----------
 1 file changed, 35 insertions(+), 43 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index 22bbeb212f0e..e9b02b9cd385 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -1,22 +1,31 @@
 { lib
-, fetchFromGitLab
-, flutter2
-, olm
+, stdenv
+, fetchzip
 , imagemagick
+, autoPatchelfHook
+, gtk3
+, libsecret
+, jsoncpp
+, wrapGAppsHook
 , makeDesktopItem
 }:
 
-flutter2.mkFlutterApp rec {
-  pname = "fluffychat";
-  version = "1.2.0";
-
-  vendorHash = "sha256-1PDX023WXRmRe/b1L+6Du91BvGwYNp3YATqYSQdPrRY=";
+let
+  version = "1.10.0";
+  # map of nix platform -> expected url platform
+  platformMap = {
+    x86_64-linux = "linux-x86";
+    aarch64-linux = "linux-arm64";
+  };
+in
+stdenv.mkDerivation {
+  inherit version;
+  name = "fluffychat";
 
-  src = fetchFromGitLab {
-    owner = "famedly";
-    repo = "fluffychat";
-    rev = "v${version}";
-    hash = "sha256-PJH3jMQc6u9R6Snn+9rNN8t+8kt6l3Xt7zKPbpqj13E=";
+  src = fetchzip {
+    url = "https://gitlab.com/api/v4/projects/16112282/packages/generic/fluffychat/${version}/fluffychat-${platformMap.${stdenv.hostPlatform.system}}.tar.gz";
+    stripRoot = false;
+    sha256 = "sha256-SbzTEMeJRFEUN0nZF9hL0UEzTWl1VtHVPIx/AGgQvM8=";
   };
 
   desktopItem = makeDesktopItem {
@@ -28,45 +37,27 @@ flutter2.mkFlutterApp rec {
     categories = [ "Chat" "Network" "InstantMessaging" ];
   };
 
-  buildInputs = [
-    olm
-  ];
-
-  nativeBuildInputs = [
-    imagemagick
-  ];
-
-  flutterExtraFetchCommands = ''
-    M=$(echo $TMP/.pub-cache/hosted/pub.dartlang.org/matrix-*)
-    sed -i $M/scripts/prepare.sh \
-      -e "s|/usr/lib/x86_64-linux-gnu/libolm.so.3|/bin/sh|g"  \
-      -e "s|if which flutter >/dev/null; then|exit; if which flutter >/dev/null; then|g"
+  buildInputs = [ gtk3 libsecret jsoncpp ];
+  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook imagemagick ];
 
-    pushd $M
-    bash scripts/prepare.sh
-    popd
-  '';
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share
+    mv * $out/share
 
-  # replace olm dummy path
-  postConfigure = ''
-    M=$(echo $depsFolder/.pub-cache/hosted/pub.dartlang.org/matrix-*)
-    ln -sf ${olm}/lib/libolm.so.3 $M/ffi/olm/libolm.so
-  '';
+    ln -s $out/share/fluffychat $out/bin/fluffychat
 
-  postInstall = ''
-    FAV=$out/app/data/flutter_assets/assets/favicon.png
+    FAV=$out/share/data/flutter_assets/assets/favicon.png
     ICO=$out/share/icons
 
     install -D $FAV $ICO/fluffychat.png
     mkdir $out/share/applications
     cp $desktopItem/share/applications/*.desktop $out/share/applications
-
-    for s in 24 32 42 64 128 256 512; do
+    for size in 24 32 42 64 128 256 512; do
       D=$ICO/hicolor/''${s}x''${s}/apps
       mkdir -p $D
-      convert $FAV -resize ''${s}x''${s} $D/fluffychat.png
+      convert $FAV -resize ''${size}x''${size} $D/fluffychat.png
     done
-
     substituteInPlace $out/share/applications/*.desktop \
       --subst-var out
   '';
@@ -75,7 +66,8 @@ flutter2.mkFlutterApp rec {
     description = "Chat with your friends (matrix client)";
     homepage = "https://fluffychat.im/";
     license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ mkg20001 ];
-    platforms = platforms.linux;
+    maintainers = with maintainers; [ mkg20001 gilice ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
   };
 }
