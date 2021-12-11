From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3.pkgs.binaryornot: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:08 +0000
Message-ID: <150251.patch.0982e68658a6@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/0982e68658a6fadc676313e4ebf6ed0fbd527b0f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../development/python-modules/binaryornot/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/binaryornot/default.nix b/pkgs/development/python-modules/binaryornot/default.nix
index 103bd79294e6..bac367500fc6 100644
--- a/pkgs/development/python-modules/binaryornot/default.nix
+++ b/pkgs/development/python-modules/binaryornot/default.nix
@@ -1,12 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi, chardet, hypothesis }:
+{ lib, buildPythonPackage, fetchFromGitHub, chardet, hypothesis }:
 
 buildPythonPackage rec {
   pname = "binaryornot";
   version = "0.4.4";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "359501dfc9d40632edc9fac890e19542db1a287bbcfa58175b66658392018061";
+  src = fetchFromGitHub {
+     owner = "audreyr";
+     repo = "binaryornot";
+     rev = "0.4.4";
+     sha256 = "1k1a77s4ynd7gbnw4cmdnmy5pzbxxvxfcvrv217h0g7zrhzwivm4";
   };
 
   prePatch = ''
