From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] python310Packages.napari-svg: disable on unsupported Python releases
Date: Fri, 24 Feb 2023 20:33:23 +0000
Message-ID: <218077.patch.c511b7532a97@nixpkgs.nixlore.dev>
In-Reply-To: <218077@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077/commits/c511b7532a97d5aefa73ddb5a5102a5ba56dea9b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napari-svg/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/napari-svg/default.nix b/pkgs/development/python-modules/napari-svg/default.nix
index 5aad169bbef4..304a5a5c48ac 100644
--- a/pkgs/development/python-modules/napari-svg/default.nix
+++ b/pkgs/development/python-modules/napari-svg/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , imageio
 , napari-plugin-engine
+, pythonOlder
 , setuptools-scm
 , vispy
 }:
@@ -10,6 +11,9 @@
 buildPythonPackage rec {
   pname = "napari-svg";
   version = "0.1.5";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "napari";
