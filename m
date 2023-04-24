From: "Alissa Ceres" <aqh+gh@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raysession: Add bash to buildInputs
Date: Mon, 24 Apr 2023 15:07:55 +0000
Message-ID: <227970.patch.ffb470ec4567@nixpkgs.nixlore.dev>
In-Reply-To: <227970@nixpkgs.nixlore.dev>
References: <227970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227970/commits/ffb470ec45671f97e57a29d2e8c852ccf589ce47
X-GitHub-Login: esceral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed since all executables are bash scripts that need their shebang patched.
---
 pkgs/applications/audio/raysession/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
index 2cae90bdd8d0..279d0f85b218 100644
--- a/pkgs/applications/audio/raysession/default.nix
+++ b/pkgs/applications/audio/raysession/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildPythonApplication, libjack2, pydbus, pyliblo, pyqt5, qttools, which }:
+{ lib, fetchurl, buildPythonApplication, libjack2, pydbus, pyliblo, pyqt5, qttools, which, bash }:
 
 buildPythonApplication rec {
   pname = "raysession";
@@ -23,7 +23,7 @@ buildPythonApplication rec {
     qttools # lrelease to build translations.
     which   # which to find lrelease.
   ];
-  buildInputs = [ libjack2 ];
+  buildInputs = [ libjack2 bash ];
   propagatedBuildInputs = [ pydbus pyliblo pyqt5 ];
 
   dontWrapQtApps = true; # The program is a python script.
