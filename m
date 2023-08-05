From: "Red Star Over Earth" <rs0vere@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watt-toolkit: init at 2.8.6
Date: Sat, 05 Aug 2023 04:46:54 +0000
Message-ID: <247276.patch.dc8096826abb@nixpkgs.nixlore.dev>
In-Reply-To: <247276@nixpkgs.nixlore.dev>
References: <247276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247276/commits/dc8096826abb3a3e5addc633ea74a58cceb1c78d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/watt-toolkit/default.nix             | 89 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/applications/misc/watt-toolkit/default.nix

diff --git a/pkgs/applications/misc/watt-toolkit/default.nix b/pkgs/applications/misc/watt-toolkit/default.nix
new file mode 100644
index 000000000000..cc9b04748790
--- /dev/null
+++ b/pkgs/applications/misc/watt-toolkit/default.nix
@@ -0,0 +1,89 @@
+{ lib
+, stdenv
+, fetchurl
+, dpkg
+, imagemagick
+, copyDesktopItems
+, makeDesktopItem
+, autoPatchelfHook
+, wrapGAppsHook
+, icu
+, openssl
+, xorg
+}:
+
+let
+  version = "2.8.6";
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/BeyondDimension/SteamTools/releases/download/${version}/Steam++_linux_x64_v${version}.deb";
+      sha256 = "183393l89s1il6ihyhwn3aai13yvgdi6831c09zmpvlcbaks0l9d";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/BeyondDimension/SteamTools/releases/download/${version}/Steam++_linux_arm64_v${version}.deb";
+      sha256 = "1k3j9kr6mkrni7cbszb5sx4bj25ajdqsjlcrz4hm9kd3fc054zgf";
+    };
+  };
+  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation rec {
+  pname = "watt-toolkit";
+  inherit version src;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    wrapGAppsHook
+    imagemagick
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "watt-toolkit";
+      exec = "watt-toolkit";
+      icon = "watt-toolkit";
+      comment = meta.description;
+      desktopName = "Watt Toolkit";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt $out/bin $out/share/icons/hicolor/256x256/apps
+    cp -r usr/share/Steam++ $out/opt/watt-toolkit
+    magick usr/share/Steam++/Steam++.ico watt-toolkit.png
+    install -Dm644 watt-toolkit-0.png $out/share/icons/hicolor/256x256/apps/watt-toolkit.png
+    ln -sf $out/opt/watt-toolkit/Steam++ $out/bin/watt-toolkit
+
+    runHook postInstall
+  '';
+
+  preFixup =
+    let
+      libpath = lib.makeLibraryPath
+        ([
+          icu
+          openssl
+          xorg.libX11
+          xorg.libICE
+          xorg.libSM
+        ]);
+    in
+    ''
+      gappsWrapperArgs+=(
+        --set LD_LIBRARY_PATH ${libpath}
+      )
+    '';
+
+  meta = with lib; {
+    homepage = "https://steampp.net";
+    description = "A cross-platform Steam toolbox";
+    license = licenses.gpl3Only;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ rs0vere ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b2b5ef643f7..f0aed374d1b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35979,6 +35979,8 @@ with pkgs;
 
   watershot = callPackage ../applications/misc/watershot { };
 
+  watt-toolkit = callPackage ../applications/misc/watt-toolkit { };
+
   w3m = callPackage ../applications/networking/browsers/w3m { };
 
   # Should always be the version with the most features
