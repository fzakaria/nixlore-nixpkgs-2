From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.pytest-logdog: propagate setuptools
Date: Thu, 15 Sep 2022 14:30:20 +0000
Message-ID: <191339.patch.606d511ef6e4@nixpkgs.nixlore.dev>
In-Reply-To: <191339@nixpkgs.nixlore.dev>
References: <191339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191339/commits/606d511ef6e4081ab5baaa4d7d98eaa19b9e26b2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses pkg_resources, but does not declare a dependency on it.
---
 pkgs/development/python-modules/pytest-logdog/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-logdog/default.nix b/pkgs/development/python-modules/pytest-logdog/default.nix
index c626a1cfac9e..bba0f092fd3f 100644
--- a/pkgs/development/python-modules/pytest-logdog/default.nix
+++ b/pkgs/development/python-modules/pytest-logdog/default.nix
@@ -4,6 +4,7 @@
 , pytest
 , pytestCheckHook
 , pythonOlder
+, setuptools
 , setuptools-scm
 }:
 
@@ -31,6 +32,9 @@ buildPythonPackage rec {
     pytest
   ];
 
+  propagatedBuildInputs = [
+    setuptools
+  ];
 
   checkInputs = [
     pytestCheckHook
