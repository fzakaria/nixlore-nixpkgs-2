From: "Berry Phillips" <berry@berryp.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resilio-sync: add darwin support
Date: Mon, 13 Feb 2023 13:28:45 +0000
Message-ID: <216164.patch.3565a7ef1bb1@nixpkgs.nixlore.dev>
In-Reply-To: <216164@nixpkgs.nixlore.dev>
References: <216164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216164/commits/3565a7ef1bb17a4b3ee4af18619f2c2f845ef2f6
X-GitHub-Login: berryp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/resilio-sync/darwin.nix        | 20 +++++++++
 .../networking/resilio-sync/default.nix       | 45 ++++++++++---------
 .../networking/resilio-sync/linux.nix         | 22 +++++++++
 3 files changed, 66 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/applications/networking/resilio-sync/darwin.nix
 create mode 100644 pkgs/applications/networking/resilio-sync/linux.nix

diff --git a/pkgs/applications/networking/resilio-sync/darwin.nix b/pkgs/applications/networking/resilio-sync/darwin.nix
new file mode 100644
index 000000000000..c41685ec2f3c
--- /dev/null
+++ b/pkgs/applications/networking/resilio-sync/darwin.nix
@@ -0,0 +1,20 @@
+{ stdenv
+, pname
+, version
+, src
+, meta
+, undmg
+}:
+
+stdenv.mkDerivation {
+  inherit pname version src meta;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+  '';
+}
diff --git a/pkgs/applications/networking/resilio-sync/default.nix b/pkgs/applications/networking/resilio-sync/default.nix
index c52e96066f8c..0856bfa3ac52 100644
--- a/pkgs/applications/networking/resilio-sync/default.nix
+++ b/pkgs/applications/networking/resilio-sync/default.nix
@@ -1,42 +1,45 @@
-{ lib, stdenv, fetchurl, libxcrypt, ... }:
-
-stdenv.mkDerivation rec {
+{ lib, stdenv, callPackage, fetchurl, libxcrypt, ... }:
+let
   pname = "resilio-sync";
   version = "2.7.3";
 
-  src = {
-    x86_64-linux = fetchurl {
+  sources = rec {
+    x86_64-linux = {
       url = "https://download-cdn.resilio.com/${version}/linux-x64/resilio-sync_x64.tar.gz";
       sha256 = "sha256-DYQs9KofHkvtlsRQHRLwQHoHwSZkr40Ih0RVAw2xv3M=";
     };
 
-    i686-linux = fetchurl {
+    i686-linux = {
       url = "https://download-cdn.resilio.com/${version}/linux-i386/resilio-sync_i386.tar.gz";
       sha256 = "sha256-PFKVBs0KthG4tuvooHkAciPhNQP0K8oi2LyoRUs5V7I=";
     };
 
-    aarch64-linux = fetchurl {
+    aarch64-linux = {
       url = "https://download-cdn.resilio.com/${version}/linux-arm64/resilio-sync_arm64.tar.gz";
       sha256 = "sha256-o2DlYOBTkFhQMEDJySlVSNlVqLNbBzacyv2oTwxrXto=";
     };
-  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  dontStrip = true; # Don't strip, otherwise patching the rpaths breaks
-  sourceRoot = ".";
+    x86_64-darwin = {
+      url = "https://download-cdn.resilio.com/${version}/osx/Resilio-Sync.dmg";
+      sha256 = "sha256-pRFP8Eyk86ggeYAsFoPBQYiArAoGinQ4hcozs0kpbWo=";
+    };
+    aarch64-darwin = x86_64-darwin;
+  };
 
-  installPhase = ''
-    install -D rslsync "$out/bin/rslsync"
-    patchelf \
-      --interpreter "$(< $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath ${lib.makeLibraryPath [ stdenv.cc.libc libxcrypt ]} "$out/bin/rslsync"
-  '';
+  src = fetchurl {
+    inherit (sources.${stdenv.system}) url sha256;
+  };
 
   meta = with lib; {
     description = "Automatically sync files via secure, distributed technology";
-    homepage    = "https://www.resilio.com/";
+    homepage = "https://www.resilio.com/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license     = licenses.unfreeRedistributable;
-    platforms   = platforms.linux;
-    maintainers = with maintainers; [ domenkozar thoughtpolice cwoac jwoudenberg ];
+    license = licenses.unfreeRedistributable;
+    platforms = builtins.attrNames sources;
+    maintainers = with maintainers; [ domenkozar thoughtpolice cwoac jwoudenberg berryp ];
   };
-}
+
+in
+if stdenv.isDarwin
+then callPackage ./darwin.nix { inherit pname version src meta; }
+else callPackage ./linux.nix { inherit pname version src meta; }
diff --git a/pkgs/applications/networking/resilio-sync/linux.nix b/pkgs/applications/networking/resilio-sync/linux.nix
new file mode 100644
index 000000000000..12938fb19b9f
--- /dev/null
+++ b/pkgs/applications/networking/resilio-sync/linux.nix
@@ -0,0 +1,22 @@
+{ stdenv
+, lib
+, pname
+, version
+, src
+, meta
+, libxcrypt
+}:
+
+stdenv.mkDerivation {
+  inherit pname version src meta;
+
+  dontStrip = true; # Don't strip, otherwise patching the rpaths breaks
+  sourceRoot = ".";
+
+  installPhase = ''
+    install -D rslsync "$out/bin/rslsync"
+    patchelf \
+      --interpreter "$(< $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath ${lib.makeLibraryPath [ stdenv.cc.libc libxcrypt ]} "$out/bin/rslsync"
+  '';
+}
