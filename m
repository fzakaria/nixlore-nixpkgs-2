From: "Robert Sand" <robert@pepzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Add remote-utilities-viewer
Date: Wed, 19 Apr 2023 23:02:09 +0000
Message-ID: <227157.patch.5654d397a76f@nixpkgs.nixlore.dev>
In-Reply-To: <227157@nixpkgs.nixlore.dev>
References: <227157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227157/commits/5654d397a76f58c7f55ba9a56fada4d62cec7caa
X-GitHub-Login: pepzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../remote-utilities-viewer/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/networking/remote/remote-utilities-viewer/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 05bb67937347..d4ad14368ac3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11848,6 +11848,12 @@
     github = "pennae";
     githubId = 82953136;
   };
+  pepzi = {
+    name = "Robert Sand";
+    email = "robert@pepzi.org";
+    github = "pepzi";
+    githubId = 766765;
+  };
   periklis = {
     email = "theopompos@gmail.com";
     github = "periklis";
diff --git a/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix b/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
new file mode 100644
index 000000000000..78d8cf7d459f
--- /dev/null
+++ b/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
@@ -0,0 +1,62 @@
+{ dpkg, stdenv, lib, fontconfig, freetype, xorg, libxkbcommon, libglvnd, makeWrapper, fetchurl }:
+stdenv.mkDerivation rec {
+  pname = "r-viewer";
+  version = "1.0.12.b12";
+
+  src = fetchurl {
+    url = "https://www.remoteutilities.com/download/viewer1.0.12.b12.deb";
+    sha256 = "b84d3ea55c25f72806db5d39eae9f7c764d9b8f70411c1d9bffdbcf5ef0fd511";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+     dpkg
+     makeWrapper
+  ];
+
+  unpackCmd = "dpkg-deb -x $src .";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    cp -R usr/share $out/
+    cp -R usr/bin $out/
+    # fix the path in the desktop file
+    substituteInPlace \
+      $out/applications/r-viewer.desktop \
+      --replace /usr/ $out/
+  '';
+
+  preFixup = let
+    libPath = lib.makeLibraryPath [
+      fontconfig
+      freetype
+      xorg.libxcb
+      xorg.libX11
+      xorg.xcbutilwm
+      xorg.xcbutilimage
+      xorg.xcbutilkeysyms
+      xorg.xcbutilrenderutil
+      libxkbcommon
+      libglvnd
+      stdenv.cc.cc.lib 
+    ];
+  in ''
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath "${libPath}" \
+      $out/bin/r-viewer
+    '';
+
+  meta = with lib; {
+    homepage = https://www.remoteutilities.com/download/linux.php;
+    description = "Remote Utilities Viewer for Linux";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = [ ];
+  };
+}
+ 
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96a42f49ceed..9303ce7f5055 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11710,6 +11710,8 @@ with pkgs;
 
   remote-touchpad = callPackage ../tools/inputmethods/remote-touchpad { };
 
+  remote-utilities-viewer = callPackage ../applications/networking/remote/remote-utilities-viewer { };
+
   reposurgeon = callPackage ../applications/version-management/reposurgeon { };
 
   reptyr = callPackage ../os-specific/linux/reptyr { };
