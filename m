From: "Anatolii Popov" <anatolii.popov@aiven.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: init at 1.27.2.13801
Date: Thu, 15 Dec 2022 19:22:49 +0000
Message-ID: <206288.patch.afad573a6d25@nixpkgs.nixlore.dev>
In-Reply-To: <206288@nixpkgs.nixlore.dev>
References: <206288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206288/commits/afad573a6d25d05e8654e38b8f2ed65b81f527d0
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

init: JetBrains Toolbox
---
 .../misc/jetbrains-toolbox/default.nix        | 83 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/applications/misc/jetbrains-toolbox/default.nix

diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
new file mode 100644
index 000000000000..af1ee22c407a
--- /dev/null
+++ b/pkgs/applications/misc/jetbrains-toolbox/default.nix
@@ -0,0 +1,83 @@
+{ stdenv
+, lib
+, glibc
+, xcbutilkeysyms
+, gcc
+, zlib
+, libsecret
+, xorg
+, libcef
+, libdbusmenu-gtk3
+, libdbusmenu
+, pcre
+, jetbrains
+, fetchzip
+, makeDesktopItem
+, makeWrapper
+, runCommand
+, appimageTools
+, patchelf
+}:
+let
+  pname = "jetbrains-toolbox";
+  version = "1.27.3.14493";
+  name = "jetbrains-toolbox";
+  src = fetchzip {
+    url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}.tar.gz";
+    sha256 = "sha256-aK5T95Yg8Us8vkznWlDHnPiPAKiUtlU0Eswl9rD01VY=";
+    stripRoot = false;
+  };
+  libPath = lib.makeLibraryPath [ stdenv.cc.cc.lib glibc xorg.xcbutilkeysyms gcc zlib libsecret xorg.libXext ];
+  extractApp = { name, src }: runCommand "${name}-extracted"
+    {
+      buildInputs = [ appimageTools.appimage-exec patchelf gcc libcef ];
+    } ''
+    appimage-exec.sh -x $out ${src}/${name}-${version}/${name}
+    patchelf \
+      --set-rpath "${libPath}:$out/jre/lib:/usr/lib64" \
+      --set-interpreter ${glibc}/lib64/ld-linux-x86-64.so.2 \
+      $out/jetbrains-toolbox
+    patchelf --set-interpreter ${glibc}/lib64/ld-linux-x86-64.so.2 $out/glibcversion
+  '';
+  appimageContents = extractApp {
+    inherit name src;
+  };
+
+  appimage = appimageTools.wrapAppImage {
+    inherit name;
+    src = appimageContents;
+    extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.targetPkgs pkgs) ++ [ pkgs.libsecret pkgs.libcef pkgs.zlib pkgs.xorg.xcbutilkeysyms pkgs.libdbusmenu-gtk3 pkgs.libdbusmenu pkgs.pcre pkgs.jetbrains.jdk pkgs.xorg.xcbutilkeysyms pkgs.xorg.libXext ];
+  };
+  desktopItem = makeDesktopItem {
+    name = "JetBrains Toolbox";
+    exec = "jetbrains-toolbox";
+    comment = "JetBrains Toolbox";
+    desktopName = "JetBrains Toolbox";
+    type = "Application";
+    icon = "/run/current-system/sw/share/icons/${name}.svg";
+    terminal = false;
+    categories = [ "Development" ];
+    startupWMClass = "jetbrains-toolbox";
+    startupNotify = false;
+  };
+
+in
+stdenv.mkDerivation {
+  inherit src name appimage;
+
+  nativeBuildInputs = [ makeWrapper ];
+  installPhase = ''
+    mkdir -pv $out/share/applications
+    mkdir -pv $out/share/icons
+    cp -r ${appimageContents}/.DirIcon $out/share/icons/${name}.svg
+    cp -r ${desktopItem}/share/applications/*  $out/share/applications/
+    makeWrapper ${appimage}/bin/${name} $out/bin/${name} --append-flags "--update-failed"
+  '';
+  meta = with lib; {
+    description = "Jetbrains Toolbox";
+    homepage = "https://jetbrains.com/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ AnatolyPopov ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d4d7a4ff91b..ec3e73c6336a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17081,6 +17081,8 @@ with pkgs;
 
   infracost = callPackage ../tools/misc/infracost { };
 
+  jetbrains-toolbox = callPackage ../applications/misc/jetbrains-toolbox { };
+
   msp430GccSupport = callPackage ../development/misc/msp430/gcc-support.nix { };
 
   msp430Newlib      = callPackage ../development/misc/msp430/newlib.nix { };
