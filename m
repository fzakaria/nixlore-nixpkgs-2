From: "ProminentRetail" <me@jakepark.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tastytrade: init at 2.5.4
Date: Tue, 10 Oct 2023 01:32:02 +0000
Message-ID: <260108.patch.3565cbab563f@nixpkgs.nixlore.dev>
In-Reply-To: <260108@nixpkgs.nixlore.dev>
References: <260108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260108/commits/3565cbab563f0b0b7eb7ad8cacfaea6c91d1327f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tastytrade/package.nix | 114 +++++++++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/ta/tastytrade/package.nix

diff --git a/pkgs/by-name/ta/tastytrade/package.nix b/pkgs/by-name/ta/tastytrade/package.nix
new file mode 100644
index 000000000000..33ff8e890819
--- /dev/null
+++ b/pkgs/by-name/ta/tastytrade/package.nix
@@ -0,0 +1,114 @@
+{ lib
+, stdenv
+, fetchurl
+, autoPatchelfHook
+, dpkg
+, makeBinaryWrapper
+, alsa-lib
+, atk
+, at-spi2-atk
+, cairo
+, cups
+, dbus
+, expat
+, freetype
+, glib
+, gtk3
+, libdrm
+, libGL
+, libxkbcommon
+, mesa
+, nspr
+, nss
+, pango
+, xdg-utils
+, xorg
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tastytrade";
+  version = "2.5.4";
+
+  src = fetchurl {
+    url = "https://download.tastytrade.com/desktop-2.x.x/${finalAttrs.version}/tastytrade-${finalAttrs.version}-1_amd64.deb";
+    hash = "sha256-j1qTMeaxHLkpjpYL6zf3Q7aT4aR94LRG7tW3ZUHkCp0=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    alsa-lib
+    atk
+    at-spi2-atk
+    cairo
+    cups
+    dbus
+    expat
+    freetype
+    glib
+    gtk3
+    libdrm
+    libGL
+    libxkbcommon
+    mesa
+    nspr
+    nss
+    pango
+    xdg-utils
+    xorg.libxcb
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXtst
+    xorg.libXxf86vm
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r opt/tastytrade/* $out
+
+    mkdir $out/share/applications
+    mv $out/lib/tastytrade-tastytrade.desktop $out/share/applications/tastytrade.desktop
+    substituteInPlace $out/share/applications/tastytrade.desktop \
+      --replace /opt/tastytrade/bin/ "" \
+      --replace /opt/tastytrade/lib/tastytrade.png tastytrade \
+      --replace Categories=tastyworks Categories=Finance
+    echo StartupWMClass=tasty.javafx.launcher.LauncherFxApp >> $out/share/applications/tastytrade.desktop
+
+    mkdir $out/share/icons
+    mv $out/lib/tastytrade.png $out/share/icons
+
+    addAutoPatchelfSearchPath $out/lib/runtime/lib
+    addAutoPatchelfSearchPath $out/lib/runtime/lib/server
+
+    wrapProgram $out/bin/tastytrade --prefix LD_LIBRARY_PATH : ${ lib.makeLibraryPath finalAttrs.buildInputs }:$out/lib/runtime/lib:$out/lib/runtime/lib/server
+    mv $out/lib/app/tastytrade.cfg $out/lib/app/.tastytrade-wrapped.cfg
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Options, futures and stock trading brokerage";
+    homepage = "https://tastytrade.com/trading-platforms/#desktop";
+    changelog = "https://support.tastyworks.com/support/solutions/articles/43000435186-tastytrade-desktop-release-notes";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ prominentretail ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "tastytrade";
+  };
+})
