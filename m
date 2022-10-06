From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watt-toolkit: init at 2.8.4
Date: Thu, 06 Oct 2022 11:05:27 +0000
Message-ID: <194741.patch.4bafeb91d333@nixpkgs.nixlore.dev>
In-Reply-To: <194741@nixpkgs.nixlore.dev>
References: <194741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194741/commits/4bafeb91d333a8eabbbc892b34cf50cee0683359
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/watt-toolkit/default.nix             | 85 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/applications/misc/watt-toolkit/default.nix

diff --git a/pkgs/applications/misc/watt-toolkit/default.nix b/pkgs/applications/misc/watt-toolkit/default.nix
new file mode 100644
index 000000000000..4c056062d68c
--- /dev/null
+++ b/pkgs/applications/misc/watt-toolkit/default.nix
@@ -0,0 +1,85 @@
+{ lib
+, stdenv
+, fetchurl
+, dpkg
+, autoPatchelfHook
+, makeWrapper
+, copyDesktopItems
+, makeDesktopItem
+, libcap
+, zlib
+, libcxx
+, fontconfig
+, icu
+, openssl
+, libX11
+}:
+
+stdenv.mkDerivation rec {
+  pname = "watt-toolkit";
+  version = "2.8.4";
+
+  src = fetchurl {
+    url = "https://github.com/BeyondDimension/SteamTools/releases/download/${version}/Steam++_linux_x64_v${version}.deb";
+    sha256 = "sha256-s44C8RKmj9TtmG37O2mLrut+JWkHnA//DoNANelCBHs=";
+  };
+
+  icon = fetchurl {
+    url = "https://github.com/BeyondDimension/SteamTools/raw/${version}/resources/AppIcon/Logo_64.png";
+    sha256 = "sha256-HH4rFntrRXxoXQ1IkBR+33DrKj7u+xKqQt3QxyGy9J0=";
+  };
+
+  buildInputs = [
+    libcap
+    zlib
+    libcxx
+    fontconfig
+    icu
+    openssl
+    libX11
+  ];
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper copyDesktopItems ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  desktopItems = lib.toList (makeDesktopItem {
+    name = "watt-toolkit";
+    exec = "watt-toolkit";
+    icon = "watt-toolkit";
+    comment = "A cross-platform Steam toolbox";
+    desktopName = "Watt Toolkit";
+    categories = [ "Utility" ];
+    keywords = [ "Steam" "Steam++" "WattToolkit" ];
+  });
+
+  unpackPhase = ''
+    ${dpkg}/bin/dpkg -x $src .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/watt-toolkit
+    install -Dm755 usr/share/Steam++/* $out/opt/watt-toolkit
+    install -Dm644 $icon $out/share/icons/hicolor/64x64/apps/watt-toolkit.png
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper $out/opt/watt-toolkit/Steam++ $out/bin/watt-toolkit \
+      --argv0 "watt-toolkit" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}"
+  '';
+
+  meta = with lib; {
+    description = "A cross-platform Steam toolbox";
+    homepage = "https://steampp.net";
+    changelog = "https://steampp.net/changelog";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ candyc1oud ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2cf0f6efe6a..6803aa798b2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12274,6 +12274,8 @@ with pkgs;
 
   wakatime = python2Packages.callPackage ../tools/misc/wakatime { };
 
+  watt-toolkit = callPackage ../applications/misc/watt-toolkit { };
+
   weather = callPackage ../applications/misc/weather { };
 
   wego = callPackage ../applications/misc/wego { };
