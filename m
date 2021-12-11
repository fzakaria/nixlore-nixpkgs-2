From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3.pkgs.cppy: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:01 +0000
Message-ID: <150251.patch.f06db4a0d797@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/f06db4a0d797542b58dd87e006bb3ef29646fb1c
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/cppy/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cppy/default.nix b/pkgs/development/python-modules/cppy/default.nix
index fffa91744248..2f8a922411ba 100644
--- a/pkgs/development/python-modules/cppy/default.nix
+++ b/pkgs/development/python-modules/cppy/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , isPy3k
 }:
 
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "cppy";
   version = "1.1.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "4eda6f1952054a270f32dc11df7c5e24b259a09fddf7bfaa5f33df9fb4a29642";
+  src = fetchFromGitHub {
+     owner = "nucleic";
+     repo = "cppy";
+     rev = "1.1.0";
+     sha256 = "1jlnrhrplhvi0p4ymak2lcv1wg3npf0np86vb911rj05fnplpwly";
   };
 
   # Headers-only library, no tests
