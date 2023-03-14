From: "Kyle Sferrazza" <git@kylesferrazza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cerebro: init at 0.11.0
Date: Tue, 14 Mar 2023 23:43:30 +0000
Message-ID: <221238.patch.1948eafaa314@nixpkgs.nixlore.dev>
In-Reply-To: <221238@nixpkgs.nixlore.dev>
References: <221238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221238/commits/1948eafaa3142ab8a560bd7d5f0d7262cfa222d1
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cerebro/package.nix | 64 +++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ce/cerebro/package.nix

diff --git a/pkgs/by-name/ce/cerebro/package.nix b/pkgs/by-name/ce/cerebro/package.nix
new file mode 100644
index 000000000000..039cc1de47a3
--- /dev/null
+++ b/pkgs/by-name/ce/cerebro/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  electron,
+  libsecret,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cerebro";
+  version = "0.11.0";
+
+  src = fetchurl {
+    url = "https://github.com/cerebroapp/cerebro/releases/download/v${version}/Cerebro-${version}.AppImage";
+    hash = "sha256-+rjAMoQI3KTmHGFnyFoe20qIrAEi0DL3ksInFy677P8=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname src version; };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/cerebro $out/share/applications $out/share/icons/hicolor/512x512
+
+    cp -a ${appimageContents}/{locales,resources} $out/share/cerebro
+    cp -a ${appimageContents}/cerebro.desktop $out/share/applications/cerebro.desktop
+    cp -a ${appimageContents}/usr/share/icons/hicolor/512x512/apps $out/share/icons/hicolor/512x512
+
+    substituteInPlace $out/share/applications/cerebro.desktop \
+      --replace 'Exec=AppRun' 'Exec=cerebro'
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${electron}/bin/electron $out/bin/cerebro \
+      --add-flags $out/share/cerebro/resources/app.asar \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          stdenv.cc.cc
+          libsecret
+        ]
+      }" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+  '';
+
+  meta = {
+    homepage = "https://www.cerebroapp.com/";
+    description = "Open-source launcher to improve your productivity and efficiency";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kylesferrazza ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "cerebro";
+  };
+}
