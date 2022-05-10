From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] openbr: drop
Date: Tue, 10 May 2022 20:40:59 +0000
Message-ID: <172383.patch.0bd5909ea7ae@nixpkgs.nixlore.dev>
In-Reply-To: <172383@nixpkgs.nixlore.dev>
References: <172383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172383/commits/0bd5909ea7ae25fb5cd2667128d3c161abcbdb76
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken since 2016-05-08
---
 pkgs/development/libraries/openbr/default.nix | 27 -------------------
 pkgs/top-level/qt5-packages.nix               |  2 --
 2 files changed, 29 deletions(-)
 delete mode 100644 pkgs/development/libraries/openbr/default.nix

diff --git a/pkgs/development/libraries/openbr/default.nix b/pkgs/development/libraries/openbr/default.nix
deleted file mode 100644
index 8e56e250ac40..000000000000
--- a/pkgs/development/libraries/openbr/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, opencv, qtbase, qtsvg }:
-
-stdenv.mkDerivation {
-
-  version = "0.5";
-  pname = "openbr";
-
-  src = fetchFromGitHub {
-    owner = "biometrics";
-    repo = "openbr";
-    rev = "cc364a89a86698cd8d3052f42a3cb520c929b325";
-    sha256 = "12y00cf5dlzp9ciiwbihf6xhlkdxpydhscv5hwp83qjdllid9rrz";
-  };
-
-  buildInputs = [ opencv qtbase qtsvg ];
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = {
-    description = "Open Source Biometric Recognition";
-    homepage = "http://openbiometrics.org/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [flosse];
-    platforms = with lib.platforms; linux;
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 7629790d50d4..8551c5f9bff2 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -154,8 +154,6 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   mlt = callPackage ../development/libraries/mlt/qt-5.nix { };
 
-  openbr = callPackage ../development/libraries/openbr { };
-
   phonon = callPackage ../development/libraries/phonon { };
 
   phonon-backend-gstreamer = callPackage ../development/libraries/phonon/backends/gstreamer.nix { };
