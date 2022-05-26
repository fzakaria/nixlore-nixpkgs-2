From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/64] Revert "smokeqt: init at v4.14.3"
Date: Thu, 26 May 2022 00:18:17 +0000
Message-ID: <174634.patch.2b85e7e9b873@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634/commits/2b85e7e9b8735246da30d80359df82b15217e8be
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fd3646f5177ec74430218f1f24c1bc40be4990a2.
---
 .../development/libraries/smokeqt/default.nix | 21 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 23 deletions(-)
 delete mode 100644 pkgs/development/libraries/smokeqt/default.nix

diff --git a/pkgs/development/libraries/smokeqt/default.nix b/pkgs/development/libraries/smokeqt/default.nix
deleted file mode 100644
index 145a9f243bb3..000000000000
--- a/pkgs/development/libraries/smokeqt/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ pkgs, lib, ... }:
-
-pkgs.stdenv.mkDerivation rec {
-  pname = "smokeqt";
-  version = "v4.14.3";
-  src = pkgs.fetchzip {
-    url = "https://invent.kde.org/unmaintained/${pname}/-/archive/${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-8FiEGF8gduVw5I/bi2wExGUWmjIjYEhWpjpXKJGBNMg=";
-  };
-  cmakeFlags = [
-    "-DCMAKE_CXX_STANDARD=98"
-  ];
-  buildInputs = [ pkgs.cmake pkgs.qt4 pkgs.smokegen ];
-  meta = with lib; {
-    description = "Bindings for the Qt libraries";
-    homepage = "https://invent.kde.org/unmaintained/smokeqt";
-    license = licenses.gpl2Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ uthar ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3779d53c972b..d63681b736d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6344,8 +6344,6 @@ with pkgs;
 
   smokegen = callPackage ../development/libraries/smokegen { };
 
-  smokeqt = callPackage ../development/libraries/smokeqt { };
-
   snazy = callPackage ../development/tools/snazy { };
 
   snippetpixie = callPackage ../tools/text/snippetpixie { };
