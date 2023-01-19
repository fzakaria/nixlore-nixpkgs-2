From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lgogdownloader: enable GUI
Date: Thu, 19 Jan 2023 17:37:34 +0000
Message-ID: <211620.patch.8f0bc3884df7@nixpkgs.nixlore.dev>
In-Reply-To: <211620@nixpkgs.nixlore.dev>
References: <211620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211620/commits/8f0bc3884df7b37c63894ea112041ae374fca125
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lgogdownloader/default.nix | 12 +++++++++++-
 pkgs/top-level/all-packages.nix       |  2 +-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/lgogdownloader/default.nix b/pkgs/games/lgogdownloader/default.nix
index ab029e055aa9..b49df81643b7 100644
--- a/pkgs/games/lgogdownloader/default.nix
+++ b/pkgs/games/lgogdownloader/default.nix
@@ -11,8 +11,13 @@
 , rhash
 , tinyxml-2
 , help2man
+, wrapQtAppsHook
+, qtbase
+, qtwebengine
 , testers
 , lgogdownloader
+
+, enableGui ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -30,7 +35,7 @@ stdenv.mkDerivation rec {
     cmake
     pkg-config
     help2man
-  ];
+  ] ++ lib.optional enableGui wrapQtAppsHook;
 
   buildInputs = [
     boost
@@ -40,8 +45,13 @@ stdenv.mkDerivation rec {
     liboauth
     rhash
     tinyxml-2
+  ] ++ lib.optionals enableGui [
+    qtbase
+    qtwebengine
   ];
 
+  cmakeFlags = lib.optional enableGui "-DUSE_QT_GUI=ON";
+
   passthru.tests = {
     version = testers.testVersion { package = lgogdownloader; };
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61a8fa4bc024..7a8eb6921b88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34866,7 +34866,7 @@ with pkgs;
 
   left4gore-bin = callPackage ../games/left4gore { };
 
-  lgogdownloader = callPackage ../games/lgogdownloader { };
+  lgogdownloader = libsForQt5.callPackage ../games/lgogdownloader { };
 
   liberal-crime-squad = callPackage ../games/liberal-crime-squad { };
 
