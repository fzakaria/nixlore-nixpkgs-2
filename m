From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abricotine: init at 1.0.0
Date: Wed, 01 Dec 2021 18:18:29 +0000
Message-ID: <148175.patch.29da98e2061d@nixpkgs.nixlore.dev>
In-Reply-To: <148175@nixpkgs.nixlore.dev>
References: <148175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148175/commits/29da98e2061db4f24d9ba6002f9d9fa6d64fc74d
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/abricotine/default.nix            | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/applications/editors/abricotine/default.nix

diff --git a/pkgs/applications/editors/abricotine/default.nix b/pkgs/applications/editors/abricotine/default.nix
new file mode 100644
index 000000000000..60cfb7db05ca
--- /dev/null
+++ b/pkgs/applications/editors/abricotine/default.nix
@@ -0,0 +1,77 @@
+{ stdenv, lib, fetchurl, copyDesktopItems, makeDesktopItem, makeWrapper
+, writeShellScriptBin, electron }:
+
+let
+  # This script is mandatory to make this application work
+  # without user intervention. The reasoning is specified below:
+  # https://github.com/NixOS/nixpkgs/issues/148152#issuecomment-983773905
+  exec_script = writeShellScriptBin "exec_script" ''
+    #!/usr/bin/env bash
+
+    set -euo pipefail
+
+    CONFIG_PATH="$HOME/.config/Abricotine"
+
+    if [ ! -d "$CONFIG_PATH" ]; then
+        SOURCE_SUBPATH="/opt/abricotine/resources/app.asar.unpacked/default"
+        mkdir -p "$CONFIG_PATH/app"
+        cp -R "$1$SOURCE_SUBPATH/dict" "$CONFIG_PATH/app/dict"
+        cp -R "$1$SOURCE_SUBPATH/lang" "$CONFIG_PATH/app/lang"
+        cp -R "$1$SOURCE_SUBPATH/templates" "$CONFIG_PATH/app/templates"
+        cp -R "$1$SOURCE_SUBPATH/themes" "$CONFIG_PATH/app/themes"
+        chmod -R u+w "$CONFIG_PATH/app/"
+    fi
+  '';
+
+in stdenv.mkDerivation rec {
+  pname = "abricotine";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/brrd/abricotine/releases/download/${version}/abricotine-${version}-linux-x64.tar.gz";
+    sha256 = "sha256-87vudcf1vAnkRVRoaVguHHoJwMJpsiM5+c/3m9lIxRc=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "abricotine";
+      icon = "abricotine";
+      comment = meta.description;
+      desktopName = "Abricotine";
+      genericName = "Markdown Editor";
+    })
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/abricotine $out/share/pixmaps
+    cp -r . $out/opt/abricotine
+
+    # Icons dir does not follow typical structure
+    cp $out/opt/abricotine/icons/abricotine.svg $out/share/pixmaps/
+
+    makeWrapper ${electron}/bin/electron $out/bin/abricotine \
+      --run "${exec_script}/bin/exec_script $out" \
+      --add-flags $out/opt/abricotine/resources/app.asar
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Markdown editor with inline preview";
+    homepage = "https://abricotine.brrd.fr/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ wolfangaukang ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 031e293860f2..02ecb41e7697 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1166,6 +1166,10 @@ with pkgs;
 
   yaft = callPackage ../applications/terminal-emulators/yaft { };
 
+  abricotine = callPackage ../applications/editors/abricotine {
+    electron = electron_6;
+  };
+
   aldo = callPackage ../applications/radio/aldo { };
 
   almanah = callPackage ../applications/misc/almanah { };
