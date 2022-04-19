From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuclear: 0.6.6 -> unstable-2022-04-20
Date: Tue, 19 Apr 2022 16:46:57 +0000
Message-ID: <169347.patch.06d4e1cc56c2@nixpkgs.nixlore.dev>
In-Reply-To: <169347@nixpkgs.nixlore.dev>
References: <169347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169347/commits/06d4e1cc56c270d5190ec55df32b0fa0e4eed240
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using stdenv.mkDerivation instead of appimageTools.wrapType2 as a temporary workaround because the binary needs to be wrapped with the --no-sandbox flag
---
 pkgs/applications/audio/nuclear/default.nix | 40 ++++++++++++++-------
 pkgs/top-level/all-packages.nix             |  4 ++-
 2 files changed, 30 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
index e107f44cf6f1..b374e70443b9 100644
--- a/pkgs/applications/audio/nuclear/default.nix
+++ b/pkgs/applications/audio/nuclear/default.nix
@@ -1,25 +1,39 @@
-{ appimageTools, lib, fetchurl }:
-let
+{ lib, stdenv, fetchurl, appimageTools, makeWrapper, electron }:
+
+# Using mkDerivation to wrap binary as a temporary fix for https://github.com/nukeop/nuclear/issues/1268
+stdenv.mkDerivation rec {
+  # This version works fine compared to the latest stable
   pname = "nuclear";
-  version = "0.6.6";
-  name = "${pname}-v${version}";
+  version = "unstable-2022-04-20";
+  releaseCode = "bc8b7b";
+  name = "${pname}-${releaseCode}";
 
   src = fetchurl {
-    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${name}.AppImage";
-    sha256 = "0c1335m76fv0wfbk07s8r6ln7zbmlqd66052gqfisakl8a1aafl6";
+    url = "https://github.com/nukeop/nuclear/releases/download/${releaseCode}/${name}.AppImage";
+    sha256 = "sha256-JBVr1xnTE/ePX+SZMyZpMCACtz9W/HdweOr96ib4+xk=";
   };
 
   appimageContents = appimageTools.extract { inherit name src; };
-in appimageTools.wrapType2 {
-  inherit name src;
 
-  extraInstallCommands = ''
-    mv $out/bin/${name} $out/bin/${pname}
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
 
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/share/${pname} $out/share/applications
+    cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
+    install -m 444 -D ${appimageContents}/nuclear.desktop -t $out/share/applications
+    cp -a ${appimageContents}/usr/share/icons $out/share
+    substituteInPlace $out/share/applications/nuclear.desktop \
       --replace 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+      --add-flags $out/share/${pname}/resources/app.asar \
+      --add-flags "--no-sandbox"
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d57f89d88814..2b4f690eb908 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24468,7 +24468,9 @@ with pkgs;
     noto-fonts-emoji-blob-bin
     noto-fonts-extra;
 
-  nuclear = callPackage ../applications/audio/nuclear { };
+  nuclear = callPackage ../applications/audio/nuclear {
+    electron = electron_13;
+  };
 
   nuclei = callPackage ../tools/security/nuclei { };
 
