From: "dawidsowa" <dawid_sowa@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] !fixup play-with-mpv: init at 2020-05-18
Date: Sun, 19 Jul 2020 12:59:21 +0000
Message-ID: <93473.patch.dadad73c0b49@nixpkgs.nixlore.dev>
In-Reply-To: <93473@nixpkgs.nixlore.dev>
References: <93473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93473/commits/dadad73c0b49c3a2951ed6a30129b8b1be4aff0b
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/video/play-with-mpv/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/video/play-with-mpv/default.nix b/pkgs/tools/video/play-with-mpv/default.nix
index 8a1fe446ebe2..d9ab0493160e 100644
--- a/pkgs/tools/video/play-with-mpv/default.nix
+++ b/pkgs/tools/video/play-with-mpv/default.nix
@@ -1,5 +1,11 @@
 { lib, python3Packages, fetchFromGitHub, fetchurl, youtube-dl, git }:
 
+let
+  install_freedesktop = fetchurl {
+    url = "https://github.com/thann/install_freedesktop/tarball/2673e8da4a67bee0ffc52a0ea381a541b4becdd4";
+    sha256 = "0j8d5jdcyqbl5p6sc1ags86v3hr2sghmqqi99d1mvc064g90ckrv";
+  };
+in
 python3Packages.buildPythonApplication rec {
   pname = "play-with-mpv";
   version = "unstable-2020-05-18";
@@ -11,11 +17,6 @@ python3Packages.buildPythonApplication rec {
       sha256 = "1qma8b3lnkdhxdjsnrq7n9zgy53q62j4naaqqs07kjxbn72zb4p4";
   };
 
-  install_freedesktop = fetchurl {
-    url = "https://github.com/thann/install_freedesktop/tarball/2673e8da4a67bee0ffc52a0ea381a541b4becdd4";
-    sha256 = "0j8d5jdcyqbl5p6sc1ags86v3hr2sghmqqi99d1mvc064g90ckrv";
-  };
-
   nativeBuildInputs = [ git ];
   propagatedBuildInputs = [ youtube-dl ];
 
