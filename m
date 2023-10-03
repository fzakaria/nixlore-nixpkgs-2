From: "pokon548" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zhixi: init at 2.1.3.1
Date: Tue, 03 Oct 2023 08:24:36 +0000
Message-ID: <258760.patch.03c2d885bb34@nixpkgs.nixlore.dev>
In-Reply-To: <258760@nixpkgs.nixlore.dev>
References: <258760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258760/commits/03c2d885bb342bde30b87bdb762774dae0f643fa
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zh/zhixi/package.nix | 58 +++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/zh/zhixi/package.nix

diff --git a/pkgs/by-name/zh/zhixi/package.nix b/pkgs/by-name/zh/zhixi/package.nix
new file mode 100644
index 000000000000..e857df482c8a
--- /dev/null
+++ b/pkgs/by-name/zh/zhixi/package.nix
@@ -0,0 +1,58 @@
+{ lib
+, stdenv
+, fetchurl
+, dpkg
+, makeWrapper
+, electron_25
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zhixi";
+  version = "2.1.3.1";
+
+  src = fetchurl {
+    url = "https://cdn-resource.zhixi.com/application/soft_package/channel/80004201/21C8B557/software/2.1.3.1/jIgnVa/zhixilinux_21C8B557.deb";
+    hash = "sha256-lyrtQcalSs+Z8My2AEf1K6n+Jk++4EqaDEdG33oz61M=";
+  };
+  sourceRoot = ".";
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $src .";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/${pname} $out/share/applications $out/share/icons/hicolor/512x512
+
+    cp -a opt/zhiximind-desktop/{locales,resources} $out/share/${pname}
+    cp -a usr/share/applications/zhiximind-desktop.desktop $out/share/applications/${pname}.desktop
+    cp -a usr/share/icons/hicolor/512x512/apps $out/share/icons/hicolor/512x512
+
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=/opt/zhiximind-desktop/zhiximind-desktop' 'Exec=zhiximind-desktop'
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${electron_25}/bin/electron $out/bin/zhiximind-desktop \
+      --add-flags $out/share/${pname}/resources/app.asar \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [ stdenv.cc.cc ]
+      }" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.zhixi.com/";
+    description = "A cross-platform mindmap and diagramming tool that is lightweight and easy to use";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ pokon548 ];
+    mainProgram = "zhiximind-desktop";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
