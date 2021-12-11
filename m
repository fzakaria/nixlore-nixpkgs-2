From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3.pkgs.cld2-cffi: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:37 +0000
Message-ID: <150251.patch.9c9f418ee33c@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/9c9f418ee33c37252691785b99149afe8be757a1
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/cld2-cffi/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cld2-cffi/default.nix b/pkgs/development/python-modules/cld2-cffi/default.nix
index fc5a6b0e54bc..5d739994adfc 100644
--- a/pkgs/development/python-modules/cld2-cffi/default.nix
+++ b/pkgs/development/python-modules/cld2-cffi/default.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv, buildPythonPackage, fetchPypi, six, cffi, nose }:
+{ lib, stdenv, buildPythonPackage, fetchFromGitHub, six, cffi, nose }:
 
 buildPythonPackage rec {
   pname = "cld2-cffi";
   version = "0.1.4";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0rvcdx4fdh5yk4d2nlddq1q1r2r0xqp86hpmbdn447pdcj1r8a9s";
+  src = fetchFromGitHub {
+     owner = "GregBowyer";
+     repo = "cld2-cffi";
+     rev = "0.1.4";
+     sha256 = "0mk09idn8rdmb8q31fdf3gr8dxywmc0jzp9z6hmh6pw553inspc3";
   };
 
   propagatedBuildInputs = [ six cffi ];
