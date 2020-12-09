From: "Quang Lam" <quang.lam2807@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add webcatalog.nix
Date: Wed, 09 Dec 2020 15:44:53 +0000
Message-ID: <106458.patch.d68b7340cbdd@nixpkgs.nixlore.dev>
In-Reply-To: <106458@nixpkgs.nixlore.dev>
References: <106458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106458/commits/d68b7340cbdd16de82839875b828033399d1f4f7
X-GitHub-Login: quanglam2807
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/webcatalog/generic.nix         | 65 +++++++++++++++++++
 .../webcatalog/update-webcatalog.sh           | 26 ++++++++
 .../networking/webcatalog/webcatalog.nix      | 44 +++++++++++++
 3 files changed, 135 insertions(+)
 create mode 100644 pkgs/applications/networking/webcatalog/generic.nix
 create mode 100755 pkgs/applications/networking/webcatalog/update-webcatalog.sh
 create mode 100644 pkgs/applications/networking/webcatalog/webcatalog.nix

diff --git a/pkgs/applications/networking/webcatalog/generic.nix b/pkgs/applications/networking/webcatalog/generic.nix
new file mode 100644
index 000000000000..14f629248f24
--- /dev/null
+++ b/pkgs/applications/networking/webcatalog/generic.nix
@@ -0,0 +1,65 @@
+{ stdenv, lib, makeDesktopItem
+, unzip, libXScrnSaver, wrapGAppsHook
+, gtk2, atomEnv, at-spi2-atk, autoPatchelfHook
+, systemd, fontconfig, libdbusmenu
+
+# Attributes inherit from specific versions
+, version, src, meta, sourceRoot
+, executableName, longName, shortName, pname
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+in
+  stdenv.mkDerivation {
+
+    inherit pname version src sourceRoot;
+
+    passthru = {
+      inherit executableName;
+    };
+
+    desktopItem = makeDesktopItem {
+      name = executableName;
+      desktopName = longName;
+      comment = "Turn Any Websites Into Desktop Apps.";
+      genericName = "Site-specific Browser";
+      exec = "${executableName} %F";
+      icon = "webcatalog";
+      startupNotify = "true";
+      categories = "Network;WebBrowser;";
+      mimeType = "text/plain;inode/directory;";
+    };
+
+    buildInputs = (if stdenv.isDarwin
+      then [ unzip ]
+      else [ gtk2 at-spi2-atk wrapGAppsHook ] ++ atomEnv.packages)
+        ++ [ libXScrnSaver ];
+
+    runtimeDependencies = lib.optional (stdenv.isLinux) [ (lib.getLib systemd) fontconfig.lib libdbusmenu ];
+
+    nativeBuildInputs = lib.optional (!stdenv.isDarwin) autoPatchelfHook;
+
+    dontBuild = true;
+    dontConfigure = true;
+
+    installPhase =
+      if system == "x86_64-darwin" then ''
+        mkdir -p "$out/Applications/${longName}.app" $out/bin
+        cp -r ./* "$out/Applications/${longName}.app"
+        ln -s "$out/Applications/${longName}.app/Contents/Resources/app/bin/code" $out/bin/${executableName}
+      '' else ''
+        mkdir -p $out/lib/webcatalog $out/bin
+        cp -r ./* $out/lib/webcatalog
+
+        ln -s $out/lib/webcatalog/bin/${executableName} $out/bin
+
+        mkdir -p $out/share/applications
+        ln -s $desktopItem/share/applications/${executableName}.desktop $out/share/applications/${executableName}.desktop
+
+        mkdir -p $out/share/pixmaps
+        cp $out/lib/webcatalog/resources/app/resources/linux/code.png $out/share/pixmaps/code.png
+      '';
+
+    inherit meta;
+  }
diff --git a/pkgs/applications/networking/webcatalog/update-webcatalog.sh b/pkgs/applications/networking/webcatalog/update-webcatalog.sh
new file mode 100755
index 000000000000..b1a4cea85bc0
--- /dev/null
+++ b/pkgs/applications/networking/webcatalog/update-webcatalog.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep gnused gawk
+
+# Update script for the webcatalog versions and hashes.
+# Usually doesn't need to be called by hand,
+# but is called by a bot: https://github.com/samuela/nixpkgs-upkeep/actions
+# Call it by hand if the bot fails to automatically update the versions.
+
+set -eou pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+if [ ! -f "$ROOT/webcatalog.nix" ]; then
+  echo "ERROR: cannot find webcatalog.nix in $ROOT"
+  exit 1
+fi
+
+WEBCATALOG_VER=$(curl -s -L  https://api.github.com/repos/webcatalog/webcatalog-app/releases/latest | ggrep -oP '(?<="tag_name": "v)[^"]*')
+sed -i "s/version = \".*\"/version = \"${WEBCATALOG_VER}\"/" "$ROOT/webcatalog.nix"
+
+WEBCATALOG_LINUX_URL="https://github.com/webcatalog/webcatalog-app/releases/download/v${WEBCATALOG_VER}/WebCatalog-${WEBCATALOG_VER}.tar.gz"
+WEBCATALOG_LINUX_SHA256=$(nix-prefetch-url ${WEBCATALOG_LINUX_URL})
+sed -i "s/x86_64-linux = \".\{52\}\"/x86_64-linux = \"${WEBCATALOG_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
+
+WEBCATALOG_DARWIN_URL="https://github.com/webcatalog/webcatalog-app/releases/download/v${WEBCATALOG_VER}/WebCatalog-${WEBCATALOG_VER}-mac.zip"
+WEBCATALOG_DARWIN_SHA256=$(nix-prefetch-url ${WEBCATALOG_DARWIN_URL})
+sed -i "s/x86_64-darwin = \".\{52\}\"/x86_64-darwin = \"${WEBCATALOG_DARWIN_SHA256}\"/" "$ROOT/webcatalog.nix"
diff --git a/pkgs/applications/networking/webcatalog/webcatalog.nix b/pkgs/applications/networking/webcatalog/webcatalog.nix
new file mode 100644
index 000000000000..8e902affded6
--- /dev/null
+++ b/pkgs/applications/networking/webcatalog/webcatalog.nix
@@ -0,0 +1,44 @@
+{ stdenv, lib, callPackage, fetchurl }:
+
+let
+  inherit (stdenv.hostPlatform) system;
+
+  archive_suffix = if system == "x86_64-darwin" then "-mac.zip" else ".tar.gz";
+
+  sha256 = {
+    x86_64-linux = "0yv6584y4idkl9vvmpxj5ix5brshm1vadiwf7ima84snm0fipb0n";
+    x86_64-darwin = "0igndxkwkxyjc9rkf9hbj8903hvfv7ab41q0s3gw8w5qh4b8s48x";
+  }.${system};
+in
+  callPackage ./generic.nix rec {
+    pname = "webcatalog";
+
+    executableName = "webcatalog";
+    longName = "WebCatalog";
+    shortName = "WebCatalog";
+
+    src = fetchurl {
+      url = "https://github.com/webcatalog/webcatalog-app/releases/download/v${version}/WebCatalog-${version}${archive_suffix}";
+      inherit sha256;
+    };
+
+    sourceRoot = "";
+
+    meta = with stdenv.lib; {
+      description = ''
+        Open source tool for Windows, Linux and macOS
+        that turns any websites into desktop apps
+      '';
+      longDescription = ''
+        WebCatalog is the only application store that gives you
+        access to thousands of exclusive desktop apps with many
+        amazing features to enhance your workflow. Even more,
+        it turns any websites into desktop apps, quick and easy!
+      '';
+      homepage = "https://webcatalog.app/";
+      downloadPage = "https://code.visualstudio.com/Updates";
+      license = licenses.unfree;
+      maintainers = with maintainers; [ eadwu synthetica ];
+      platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    };
+  }
