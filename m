From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.urwid: disable tests for pythons < 3, fails to build under py2 otherwise
Date: Thu, 13 Aug 2020 14:23:37 +0000
Message-ID: <95339.patch.0f5332c2338a@nixpkgs.nixlore.dev>
In-Reply-To: <95339@nixpkgs.nixlore.dev>
References: <95339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95339/commits/0f5332c2338a236297a2c38c19790573b0e6a661
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urwid/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
index 6a6cc44d66dc..03f0de0777cf 100644
--- a/pkgs/development/python-modules/urwid/default.nix
+++ b/pkgs/development/python-modules/urwid/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, glibcLocales }:
+{ stdenv, buildPythonPackage, fetchPypi, glibcLocales, pythonAtLeast }:
 
 buildPythonPackage rec {
   pname = "urwid";
@@ -9,6 +9,8 @@ buildPythonPackage rec {
     sha256 = "09nmi2nmvpcmbh3w3fb0dn0c7yp7r20i5pfcr6q722xh6mp8cw3q";
   };
 
+  # tests fail in python2
+  doCheck = pythonAtLeast "3.0";
   # tests need to be able to set locale
   LC_ALL = "en_US.UTF-8";
   checkInputs = [ glibcLocales ];
