From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3.pkgs.colorama: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:52 +0000
Message-ID: <150251.patch.c163e6098216@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/c163e60982161d13fcc38798e092cd19230f2be1
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/colorama/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/colorama/default.nix b/pkgs/development/python-modules/colorama/default.nix
index 1d472035b2f2..fb4af7b86e30 100644
--- a/pkgs/development/python-modules/colorama/default.nix
+++ b/pkgs/development/python-modules/colorama/default.nix
@@ -1,12 +1,14 @@
-{ lib, fetchPypi, buildPythonPackage }:
+{ lib, fetchFromGitHub, buildPythonPackage }:
 
 buildPythonPackage rec {
   pname = "colorama";
   version = "0.4.4";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "5941b2b48a20143d2267e95b1c2a7603ce057ee39fd88e7329b0c292aa16869b";
+  src = fetchFromGitHub {
+     owner = "tartley";
+     repo = "colorama";
+     rev = "0.4.4";
+     sha256 = "0m45zy6h6ab5137b9qpkx2m9kd55rfm4yzbja676cd58cwbp01jy";
   };
 
   # No tests in archive
