From: "Lennart Eichhorn" <lennarteichhorn@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gittyup: init at 1.1.0
Date: Thu, 05 May 2022 18:31:02 +0000
Message-ID: <171694.patch.9419578cff3a@nixpkgs.nixlore.dev>
In-Reply-To: <171694@nixpkgs.nixlore.dev>
References: <171694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171694/commits/9419578cff3acc279dc2e738f52e27151cf82f98
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gittyup/default.nix    | 117 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 119 insertions(+)
 create mode 100644 pkgs/applications/version-management/gittyup/default.nix

diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
new file mode 100644
index 000000000000..1f6536dff46b
--- /dev/null
+++ b/pkgs/applications/version-management/gittyup/default.nix
@@ -0,0 +1,117 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmark
+, mount
+, http-parser
+, perl
+, cmake
+, qtbase
+, qttools
+, git
+, git-lfs
+, ninja
+, libssh2
+, libgit2
+, pkg-config
+, libsecret
+, libgnome-keyring
+, pcre
+, wrapQtAppsHook
+, makeDesktopItem
+}:
+stdenv.mkDerivation rec {
+  pname = "gittyup";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Murmele";
+    repo = "Gittyup";
+    rev = "gittyup_v${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-WJzw1uFCE5dyI1F0FEzww05zCsYPEgeXBz+HogTYX9w=";
+  };
+
+  nativeBuildInputs = [
+    cmark
+    mount
+    http-parser
+    perl
+    cmake
+    qttools
+    ninja
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtbase
+    git
+    git-lfs
+    libssh2
+    libgit2
+    libsecret
+    libgnome-keyring
+    pcre
+  ];
+
+  cmakeFlage = [
+    "-W no-dev"
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_PREFIX_PATH=${qtbase}"
+    "-DENABLE_REPRODUCIBLE_BUILDS=ON"
+    "-DBUILD_SHARED_LIBS=OFF"
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = "Gittyup";
+    exec = "gittyup";
+    icon = pname;
+    type = "Application";
+    comment = meta.description;
+    desktopName = "Gittyup";
+    genericName = "Text Editor";
+    categories = [ "GNOME" "GTK" "Application" "Development" ];
+    startupNotify = true;
+    terminal = false;
+  };
+
+  postInstall = ''
+    # Move all created files to subdirectory
+    shopt -s extglob
+    mkdir -p $out/temp
+    mv $out/!(temp) $out/temp
+    mkdir -p $out/lib
+    mv $out/temp $out/lib/gittyup
+
+    # Remove unnecessary files
+    rm -rf "$out/lib/gittyup/"*.so.*
+    rm -rf "$out/lib/gittyup/Plugins"
+    rm -rf "$out/lib/gittyup/lib"
+    rm -rf "$out/lib/gittyup/lib64"
+    rm -rf "$out/lib/gittyup/include"
+    rm -rf "$out/lib/gittyup/share"
+
+    # Move the executable to the correct location
+    install -d "$out/bin"
+    ln -s $out/lib/gittyup/Gittyup "$out/bin/gittyup"
+    chmod 0755 "$out/bin/gittyup"
+
+    # Install the gittyup icons
+    install -Dm644 $src/rsrc/Gittyup.iconset/gittyup_logo.svg "$out/share/icons/hicolor/scalable/apps/${pname}.svg"
+    for s in 16x16 32x32 64x64 128x128 256x256 512x512; do
+      install -Dm0644 "$src/rsrc/Gittyup.iconset/icon_$s.png" "$out/share/icons/hicolor/$s/apps/${pname}.png"
+    done
+
+    # Create desktop item, so we can pick it from the KDE/GNOME menu
+    mkdir -p $out/share/applications
+    ln -s ${desktopItem}/share/applications/* $out/share/applications
+  '';
+
+  meta = with lib; {
+    description = "A graphical Git client designed to help you understand and manage your source code history";
+    homepage = "https://github.com/Murmele/Gittyup";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zebreus ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 052e72880e43..0514ad09843d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6376,6 +6376,8 @@ with pkgs;
 
   gitty = callPackage ../applications/version-management/git-and-tools/gitty { };
 
+  gittyup = libsForQt5.callPackage ../applications/version-management/gittyup { };
+
   gitui = callPackage ../applications/version-management/git-and-tools/gitui {
     inherit (darwin.apple_sdk.frameworks) Security AppKit;
   };
