From: "Aaron Binford" <aaronbinford@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add cctv-viewer application
Date: Tue, 30 May 2023 14:54:45 +0000
Message-ID: <235013.patch.850ec1be9e00@nixpkgs.nixlore.dev>
In-Reply-To: <235013@nixpkgs.nixlore.dev>
References: <235013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235013/commits/850ec1be9e00637128f3ad06b7c77639cb178693
X-GitHub-Login: MisterToolbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../video/cctv-viewer/default.nix             | 66 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/applications/video/cctv-viewer/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 88a4f7a881c9..08f35645a426 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16155,6 +16155,12 @@
     githubId = 8597964;
     name = "Anton Shkurenko";
   };
+  toolbox = {
+    email = "aaronbinford@gmail.com";
+    github = "aaronbinford";
+    githubId = 61842822;
+    name = "Aaron Binford";
+  };
   toonn = {
     email = "nixpkgs@toonn.io";
     matrix = "@toonn:matrix.org";
diff --git a/pkgs/applications/video/cctv-viewer/default.nix b/pkgs/applications/video/cctv-viewer/default.nix
new file mode 100644
index 000000000000..ef0140afc170
--- /dev/null
+++ b/pkgs/applications/video/cctv-viewer/default.nix
@@ -0,0 +1,66 @@
+{ cmake
+, fetchFromGitHub
+, ffmpeg_4
+, lib
+, libsForQt5
+, makeDesktopItem
+, makeWrapper
+, pkg-config
+, stdenv
+}:
+
+let
+  inherit (libsForQt5) qtbase wrapQtAppsHook qtmultimedia qttools;
+in
+stdenv.mkDerivation rec {
+  pname = "cctv-viewer";
+  version = "0.1.8";
+
+  src = fetchGit {
+    url = "https://github.com/iEvgeny/cctv-viewer";
+    submodules = true;
+    rev = "d7543f51c0b92d5c6292687794cda4f49c337144";
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release" 
+  ];
+
+  nativeBuildInputs = [ 
+    cmake 
+    makeWrapper
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    ffmpeg_4
+    qtbase
+    qtmultimedia
+    qttools
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "CCTV Viewer";
+      desktopName = "cctv-viewer";
+      comment = "Application for viewing multiple video streams";
+      icon = "CCTVViewerLogo";
+      exec = "cctv-viewer";
+      terminal = false;
+      categories = [ "Video" ];
+      startupNotify = true;
+    })
+  ];
+
+  postPatch = ''
+    sed -i '/install(FILES/d' CMakeLists.txt
+  '';
+
+  meta = with lib; {
+    description = "A simple application for simultaneously viewing multiple video streams";
+    homepage = "https://github.com/iEvgeny/cctv-viewer";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ toolbox ];
+    platforms = platforms.linux;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7ecd5ab4d36..74b131db299a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29455,6 +29455,8 @@ with pkgs;
 
   cadence = libsForQt5.callPackage ../applications/audio/cadence { };
 
+  cctv-viewer = callPackage ../applications/video/cctv-viewer { };
+
   cheesecutter = callPackage ../applications/audio/cheesecutter { };
 
   milkytracker = callPackage ../applications/audio/milkytracker { };
