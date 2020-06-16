From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gns3-gui: add missing qt5Full runtime dependency
Date: Tue, 16 Jun 2020 17:53:36 +0000
Message-ID: <90631.patch.b3687588fe44@nixpkgs.nixlore.dev>
In-Reply-To: <90631@nixpkgs.nixlore.dev>
References: <90631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90631/commits/b3687588fe44c193ffce4b4b02f1fc91f73764e9
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt5Full may not be installed on users' systems and the gns3-gui depends on it
explicitly
---
 pkgs/applications/networking/gns3/gui.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/gns3/gui.nix b/pkgs/applications/networking/gns3/gui.nix
index c301d48c64a6..bb5ffe001602 100644
--- a/pkgs/applications/networking/gns3/gui.nix
+++ b/pkgs/applications/networking/gns3/gui.nix
@@ -1,9 +1,8 @@
 { stable, branch, version, sha256Hash, mkOverride, commonOverrides }:
 
-{ lib, stdenv, python3, fetchFromGitHub }:
+{ lib, stdenv, pkgs, python3, fetchFromGitHub }:
 
 let
-  # TODO: This package requires qt5Full to launch
   python = python3.override {
     packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) commonOverrides;
   };
@@ -22,6 +21,7 @@ in python.pkgs.buildPythonPackage rec {
     raven psutil jsonschema # tox for check
     # Runtime dependencies
     sip (pyqt5.override { withWebSockets = true; }) distro setuptools
+    pkgs.qt5Full
   ];
 
   doCheck = false; # Failing
