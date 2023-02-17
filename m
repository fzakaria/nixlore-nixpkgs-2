From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-for-windows: init at 0.20.16
Date: Fri, 17 Feb 2023 12:39:41 +0000
Message-ID: <216792.patch.06ffea0845d7@nixpkgs.nixlore.dev>
In-Reply-To: <216792@nixpkgs.nixlore.dev>
References: <216792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216792/commits/06ffea0845d7fe146ef4ac7b70891177b22c85c9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/clash-for-windows/default.nix  | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/applications/networking/clash-for-windows/default.nix

diff --git a/pkgs/applications/networking/clash-for-windows/default.nix b/pkgs/applications/networking/clash-for-windows/default.nix
new file mode 100644
index 000000000000..d2881cd693ea
--- /dev/null
+++ b/pkgs/applications/networking/clash-for-windows/default.nix
@@ -0,0 +1,91 @@
+{ lib
+, stdenv
+, fetchurl
+, copyDesktopItems
+, makeDesktopItem
+, nodePackages
+, autoPatchelfHook
+, wrapGAppsHook
+, nss
+, nspr
+, cups
+, libdrm
+, alsa-lib
+, mesa
+, nix-update-script
+}:
+
+let
+  version = "0.20.16";
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/Fndroid/clash_for_windows_pkg/releases/download/${version}/Clash.for.Windows-${version}-x64-linux.tar.gz";
+      sha256 = "1yz0sgm1csf0n8wrx1gsnhm557qdlyljw76hln0g3h4bmlypkkm5";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/Fndroid/clash_for_windows_pkg/releases/download/${version}/Clash.for.Windows-${version}-arm64-linux.tar.gz";
+      sha256 = "11r8yxi148g8dash6ksd1zahlv81s5z58qfrmm7y9cprplxnfdz1";
+    };
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "clash-for-windows";
+  inherit version;
+
+  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook
+    copyDesktopItems
+    nodePackages.asar
+  ];
+
+  buildInputs = [
+    nss
+    nspr
+    cups
+    libdrm
+    alsa-lib
+    mesa
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt
+    cp -r . $out/opt/${pname}
+
+    mkdir -p $out/bin
+    ln -s $out/opt/${pname}/cfw $out/bin/cfw
+
+    mkdir app-extract
+    asar extract resources/app.asar app-extract
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    cp app-extract/dist/electron/static/imgs/icon_512.png "$out/share/icons/hicolor/512x512/apps/${pname}.png"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "cfw";
+      icon = pname;
+      comment = meta.description;
+      desktopName = "Clash For Windows";
+      categories = [ "Network" ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/Fndroid/clash_for_windows_pkg";
+    description = "A Windows/macOS/Linux GUI based on Clash and Electron";
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ candyc1oud ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed6900f8f3db..78559b4ca5d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4010,6 +4010,8 @@ with pkgs;
 
   clash-geoip = callPackage ../data/misc/clash-geoip { };
 
+  clash-for-windows = callPackage ../applications/networking/clash-for-windows { };
+
   clevercsv = with python3Packages; toPythonApplication clevercsv;
 
   clevis = callPackage ../tools/security/clevis {
