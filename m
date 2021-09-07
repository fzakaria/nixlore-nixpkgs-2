From: "remgodow" <remgodow+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jdownloader2: init at 2.0
Date: Tue, 07 Sep 2021 16:06:19 +0000
Message-ID: <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
In-Reply-To: <136998@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998/commits/7d075d3b7df088f979d9428a4383141db9912f5a
X-GitHub-Login: remgodow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/jdownloader2/default.nix       | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/networking/jdownloader2/default.nix

diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
new file mode 100644
index 000000000000..5ed5cb5714f1
--- /dev/null
+++ b/pkgs/applications/networking/jdownloader2/default.nix
@@ -0,0 +1,68 @@
+{ stdenv, lib, fetchurl, writeScript, makeDesktopItem, copyDesktopItems, jre, imagemagick, coreutils }:
+
+let
+
+  icon = fetchurl {
+    url = "https://jdownloader.org/_media/vote/trazo.png";
+    sha256 = "3ebab992e7dd04ffcb6c30fee1a7e2b43f3537cb2b22124b30325d25bffdac29";
+  };
+
+  wrapper = writeScript "jdownloader" ''
+    #! ${stdenv.shell}
+    PATH=${lib.makeBinPath [ jre coreutils ]}
+    JDJAR=''${XDG_DATA_HOME:-$HOME/.local/share}/jdownloader/JDownloader.jar
+    dir=`dirname "$0"`
+    if [ ! -f ''${JDJAR} ]; then
+        install -Dm755 $dir/JDownloader.jar ''${JDJAR}
+    fi
+    ${jre}/bin/java -jar ''${JDJAR} "''${@}"
+  '';
+
+in stdenv.mkDerivation rec {
+  pname = "jdownloader2";
+  version = "2.0";
+
+  #there is no https endpoint for this domain
+  src = fetchurl {
+    url = "https://archive.org/download/jdownloader_202109/JDownloader.jar";
+    sha256 = "9951b786e24fc3777a0df0a7b516ba53d0c8e778d6a69ebc29dcff86ee6b5829";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ imagemagick copyDesktopItems ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "JDownloader 2";
+      exec = wrapper;
+      icon = "jdownloader";
+      comment = "Free, open-source download management tool.";
+      desktopName = "JDownloader 2";
+      genericName = "JDownloader 2";
+      categories = "Network;";
+    })
+  ];
+
+  installPhase = ''
+    mkdir -pv $out/bin $out/share/applications
+    cp ${src} $out/bin/JDownloader.jar
+
+    # create icons
+    for size in 16 32 48 64 72 96 128 192 512 1024; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      convert -resize "$size"x"$size" \
+        ${icon} \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/jdownloader.png
+    done
+  '';
+
+  # Some easy metadata, in case I forget.
+  meta = with lib; {
+    homepage = "https://jdownloader.org/";
+    description = "Free, open-source download management tool";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ remgodow ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 748f70eefeef..a2da6eb47e01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25652,6 +25652,8 @@ with pkgs;
 
   dupd = callPackage ../tools/misc/dupd { };
 
+  jdownloader2 = callPackage ../applications/networking/jdownloader2 { };
+
   jdupes = callPackage ../tools/misc/jdupes { };
 
   jed = callPackage ../applications/editors/jed { };
