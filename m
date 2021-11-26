From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensmalltalk-vm-squeak: init at 5.0-202003021730
Date: Fri, 26 Nov 2021 10:45:19 +0000
Message-ID: <147478.patch.2dd1d8de4a06@nixpkgs.nixlore.dev>
In-Reply-To: <147478@nixpkgs.nixlore.dev>
References: <147478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147478/commits/2dd1d8de4a06161c72ae1e3e5cdfd40b3e5c79e1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the OpenSmalltalk (a.k.a. the Cog VM) virtual machine for
Squeak. It replaces the "classic" Squeak VM.
---
 .../opensmalltalk-vm-squeak/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/compilers/opensmalltalk-vm-squeak/default.nix

diff --git a/pkgs/development/compilers/opensmalltalk-vm-squeak/default.nix b/pkgs/development/compilers/opensmalltalk-vm-squeak/default.nix
new file mode 100644
index 000000000000..b0f3d6cd9ef3
--- /dev/null
+++ b/pkgs/development/compilers/opensmalltalk-vm-squeak/default.nix
@@ -0,0 +1,59 @@
+{ lib, stdenv, fetchurl, makeWrapper, alsa-lib, libGL, libpulseaudio, libuuid
+, xorg }:
+
+let rev = "202003021730";
+in stdenv.mkDerivation rec {
+  pname = "squeak";
+  version = "5.0-${rev}";
+
+  src = fetchurl {
+    url =
+      "https://github.com/OpenSmalltalk/opensmalltalk-vm/releases/download/${rev}/squeak.cog.spur_linux64x64_${rev}.tar.gz";
+    hash = "sha256-BJv7EPfIrGpwF/I8sltol4IX+gfo3Dm6+16r/JpYi1w=";
+  };
+
+  squeakSources = fetchurl {
+    url = "https://files.squeak.org/sources_files/SqueakV50.sources.gz";
+    hash = "sha256-ZViZ1VgI32LwLTEyw7utp8oaAK3UmCNJnHqsGm1IKYE=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontStrip = true;
+  dontPatchELF = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    patchelf \
+      --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      "lib/squeak/${version}/squeak"
+    cp -r lib $out/
+    gunzip < $squeakSources > $out/lib/squeak/${version}/SqueakV50.sources
+
+    makeWrapper "$out/lib/squeak/${version}/squeak" "$out/bin/squeak" \
+      --set SQUEAK_PLUGINS "$out/lib/squeak/${version}" \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath (with xorg; [
+          stdenv.cc.libc
+          alsa-lib
+          libGL
+          libICE
+          libSM
+          libX11
+          libXext
+          libXrender
+          libpulseaudio
+          libuuid
+        ])
+      }
+  '';
+
+  meta = with lib; {
+    description = "OpenSmalltalk virtual machine for Squeak";
+    homepage = "https://opensmalltalk.org/";
+    license = with licenses; [ mit ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5df9d009bf48..d2a641a2c78c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13089,6 +13089,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration CoreFoundation Security;
   };
 
+  opensmalltalk-vm-squeak = callPackage ../development/compilers/opensmalltalk-vm-squeak { };
   squeak = callPackage ../development/compilers/squeak { };
 
   squirrel-sql = callPackage ../development/tools/database/squirrel-sql {
