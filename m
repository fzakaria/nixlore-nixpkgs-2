From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] qt6: set "moveToDev" to false
Date: Thu, 13 Apr 2023 13:24:55 +0000
Message-ID: <226018.patch.97a538791c92@nixpkgs.nixlore.dev>
In-Reply-To: <226018@nixpkgs.nixlore.dev>
References: <226018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226018/commits/97a538791c925979065b7f11d1676ef585360773
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qt build system locates header files, libraries and other installed
components with paths relative to the cmake files. Thus the default
behavior of moving them to the "dev" output breaks these expectations
and is now disabled.
---
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 2 ++
 pkgs/development/libraries/qt-6/qtModule.nix       | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 3a4e6d8c8901..592ca15bcab9 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -259,6 +259,8 @@ stdenv.mkDerivation rec {
     "bin/uic"
   ];
 
+  moveToDev = false;
+
   postFixup = ''
     moveToOutput "mkspecs"   "$dev"
     moveToOutput "modules"   "$dev"
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 8efbfdece4c3..d7952db753e7 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (args // {
   nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [ cmake ninja perl ];
   propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or [ ]);
 
+  moveToDev = false;
+
   outputs = args.outputs or [ "out" "dev" ];
 
   dontWrapQtApps = args.dontWrapQtApps or true;
