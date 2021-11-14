From: "Joerie de Gram" <j.de.gram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 010-editor: init at 12.0.1
Date: Sun, 14 Nov 2021 10:16:32 +0000
Message-ID: <145896.patch.a7db7804185e@nixpkgs.nixlore.dev>
In-Reply-To: <145896@nixpkgs.nixlore.dev>
References: <145896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145896/commits/a7db7804185e8f1cf0cc539dc7070dd57a66a2da
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/010-editor/default.nix            | 83 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/applications/editors/010-editor/default.nix

diff --git a/pkgs/applications/editors/010-editor/default.nix b/pkgs/applications/editors/010-editor/default.nix
new file mode 100644
index 000000000000..aeb8d6e24b91
--- /dev/null
+++ b/pkgs/applications/editors/010-editor/default.nix
@@ -0,0 +1,83 @@
+{ lib, stdenv, fetchFromGitHub, fetchurl, makeDesktopItem, autoPatchelfHook, copyDesktopItems, perlPackages, zlib, fontconfig, freetype, libxkbcommon, cups, ... }:
+
+let
+  extract = fetchFromGitHub {
+    owner = "lod";
+    repo = "unpack-install-jammer";
+    rev = "41faa5a8c7925db4ff7ca665cca478979d177de4";
+    sha256 = "1gvx7nkg4spz245hnmzcshiy0k3qvslqlzp4if7ngdqi2pfjrn4q";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "010-editor";
+  version = "12.0.1";
+
+  src = fetchurl {
+    url = "https://download.sweetscape.com/010EditorLinux64Installer${version}.tar.gz";
+    sha256 = "0ln8qxy1mij8qnnn8dxwnvmkx69l0f0w6xnb615ihx8wyhvlmfzh";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+  ] ++ (with perlPackages; [
+    perl
+    ModernPerl
+    CompressRawLzma
+    CompressRawZlib
+    FileHomeDir
+    TermProgressBar
+    DataDump
+  ]);
+
+  buildInputs = [
+    zlib
+    freetype
+    fontconfig
+    libxkbcommon
+    cups
+  ];
+
+  # Archive does not have a subdirectory
+  setSourceRoot = "sourceRoot=$PWD";
+
+  # Use shipped Qt5 libs
+  runtimeDependencies = [ "$out" ];
+
+  postUnpack = ''
+    perl ${extract}/extract.pl -s Home=/ 010EditorLinux64Installer
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -ra install_dir/010editor $out
+
+    mkdir $out/bin
+    ln -s ../010editor $out/bin/010editor
+
+    mkdir -p $out/share/pixmaps
+    mv $out/010_icon_128x128.png $out/share/pixmaps/010-editor.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "010 Editor";
+      comment = meta.description;
+      exec = "010editor";
+      icon = pname;
+      categories = "Utility;Development";
+    })
+  ];
+
+  meta = with lib; {
+    description = "Professional text editor and hex editor";
+    homepage = "https://www.sweetscape.com/010editor/";
+    maintainers = with maintainers; [ ius ];
+    license = licenses.unfree;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afb7780e6268..dbcbb46ce956 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23918,6 +23918,8 @@ with pkgs;
 
   ### APPLICATIONS
 
+  _010-editor = callPackage ../applications/editors/010-editor { };
+
   _2bwm = callPackage ../applications/window-managers/2bwm {
     patches = config."2bwm".patches or [];
   };
