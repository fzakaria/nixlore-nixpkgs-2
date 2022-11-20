From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mediaelch: split qt5/6
Date: Sun, 20 Nov 2022 12:54:00 +0000
Message-ID: <202042.patch.8b93eb9b5186@nixpkgs.nixlore.dev>
In-Reply-To: <202042@nixpkgs.nixlore.dev>
References: <202042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202042/commits/8b93eb9b5186c5b3ea71159765183baba481c43a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mediaelch/default.nix | 11 +++++++----
 pkgs/top-level/all-packages.nix              |  4 +++-
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
index 295cab9ca160..582d3186eaad 100644
--- a/pkgs/applications/misc/mediaelch/default.nix
+++ b/pkgs/applications/misc/mediaelch/default.nix
@@ -10,7 +10,7 @@
 , ffmpeg
 , libmediainfo
 , libzen
-, qt5compat
+, qt5compat ? null # qt6 only
 , qtbase
 , qtdeclarative
 , qtmultimedia
@@ -18,7 +18,9 @@
 , qtwayland
 , quazip
 }:
-
+let
+  qtVersion = lib.versions.major qtbase.version;
+in
 stdenv.mkDerivation rec {
   pname = "mediaelch";
   version = "2.8.18";
@@ -42,20 +44,21 @@ stdenv.mkDerivation rec {
     ffmpeg
     libmediainfo
     libzen
-    qt5compat
     qtbase
     qtdeclarative
     qtmultimedia
     qtsvg
     qtwayland
     quazip
+  ] ++ lib.optional (qtVersion == "6") [
+    qt5compat
   ];
 
 
   cmakeFlags = [
     "-DDISABLE_UPDATER=ON"
     "-DUSE_EXTERN_QUAZIP=ON"
-    "-DMEDIAELCH_FORCE_QT6=ON"
+    "-DMEDIAELCH_FORCE_QT${qtVersion}=ON"
   ];
 
   # libmediainfo.so.0 is loaded dynamically
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d69f2235ad3..b6330eb25967 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30388,7 +30388,9 @@ with pkgs;
 
   media-downloader = callPackage ../applications/video/media-downloader { };
 
-  mediaelch = qt6Packages.callPackage ../applications/misc/mediaelch { };
+  mediaelch = mediaelch-qt5;
+  mediaelch-qt5 = libsForQt5.callPackage ../applications/misc/mediaelch { };
+  mediaelch-qt6 = qt6Packages.callPackage ../applications/misc/mediaelch { };
 
   mediainfo = callPackage ../applications/misc/mediainfo { };
 
