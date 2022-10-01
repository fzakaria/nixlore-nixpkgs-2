From: "YisuiDenghua" <bileiner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hmcl-bin: init at 3.5.3.227
Date: Sat, 01 Oct 2022 14:51:31 +0000
Message-ID: <193920.patch.5a982f0a8cfa@nixpkgs.nixlore.dev>
In-Reply-To: <193920@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920/commits/5a982f0a8cfa2f62ea014cc552f182b66d4796ac
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hmcl-bin/default.nix | 93 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/games/hmcl-bin/default.nix

diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
new file mode 100644
index 000000000000..e6dbef0ca9bf
--- /dev/null
+++ b/pkgs/games/hmcl-bin/default.nix
@@ -0,0 +1,93 @@
+{ lib
+, stdenv
+, glib
+, fetchurl
+, makeWrapper
+, wrapGAppsHook
+, jdk
+, xorg
+, wayland
+, libpulseaudio
+, libglvnd
+, libGL
+, dconf
+, glfw
+, makeDesktopItem
+, copyDesktopItems
+, openal
+, alsa-lib
+}:
+
+stdenv.mkDerivation rec {
+  name = "hmcl-bin";
+  version = "3.5.3.227";
+
+  src = fetchurl {
+    url = "https://github.com/huanghongxun/HMCL/releases/download/v${version}/HMCL-${version}.jar";
+    sha256 = "sha256-bq3YqNwDtASJUt6uCTdMAIBPLfmVrGu1xVCFno0JwK0=";
+  };
+
+  dontUnpack = true;
+
+  icon = fetchurl {
+    url = "https://aur.archlinux.org/cgit/aur.git/plain/craft_table.png?h=hmcl-bin";
+    sha256 = "sha256-KYmhtTAbjHua/a5Wlsak5SRq+i1PHz09rVwZLwNqm0w";
+  };
+
+  buildInputs = [ glib ];
+  nativeBuildInputs = [ jdk wrapGAppsHook makeWrapper copyDesktopItems ];
+
+  dontWrapGApps = true;
+
+  installPhase = let
+    libpath = with xorg; lib.makeLibraryPath ([
+      libGL
+      glfw
+      openal
+      libglvnd
+    ] ++ lib.lists.optionals stdenv.isLinux [
+      libX11
+      libXext
+      libXcursor
+      libXrandr
+      libXxf86vm
+      libpulseaudio
+      wayland
+      alsa-lib
+    ]);
+  in ''
+    runHook preInstall
+    mkdir -p $out/{bin,lib/hmcl-bin}
+    ln -s $src $out/lib/hmcl-bin/hmcl-bin.jar
+    install -Dm644 $icon $out/share/icons/hicolor/48x48/apps/hmcl.png
+    makeWrapper  ${jdk}/bin/java $out/bin/hmcl-bin \
+      --add-flags "-jar $out/lib/hmcl-bin/hmcl-bin.jar" \
+      --set LD_LIBRARY_PATH ${libpath}
+    runHook postInstall
+  '';
+
+  desktopItems = lib.toList (makeDesktopItem {
+    name = "HMCL (bin)";
+    exec = "hmcl-bin";
+    icon = "hmcl";
+    comment = "A Minecraft Launcher which is multi-functional, cross-platform and popular";
+    desktopName = "HMCL (bin)";
+    categories = [ "Game" ];
+  });
+
+
+  meta = with lib; {
+    homepage = "https://hmcl.huangyuhui.net/";
+    description = "A Minecraft Launcher which is multi-functional, cross-platform and popular";
+    longDescription = ''
+      HMCL is a cross-platform Minecraft launcher which supports
+      Mod Management, Game Customizing, Auto Installing (Forge,
+      Fabric, Quilt, LiteLoader and OptiFine), Modpack Creating,
+      UI Customization, and more.
+    '';
+    license = licenses.gpl3Plus;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    maintainers = with maintainers; [ yisuidenghua ];
+    inherit (jdk.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a1f9f0d7966..6b6f3651f946 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35904,6 +35904,8 @@ with pkgs;
 
   HentaiAtHome = callPackage ../applications/misc/HentaiAtHome { };
 
+  hmcl-bin = callPackage ../games/hmcl-bin { };
+
   hplip = callPackage ../misc/drivers/hplip { };
 
   hplipWithPlugin = hplip.override { withPlugin = true; };
