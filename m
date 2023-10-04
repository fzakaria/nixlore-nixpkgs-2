From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-wtf: 1.1.1 -> 1.2.1
Date: Wed, 04 Oct 2023 15:27:10 +0000
Message-ID: <259014.patch.349a36cd1114@nixpkgs.nixlore.dev>
In-Reply-To: <259014@nixpkgs.nixlore.dev>
References: <259014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259014/commits/349a36cd11144cbc9c3f7e88149a19bf36fb07d5
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lepture/flask-wtf/compare/v1.1.1...v1.2.1
---
 .../python-modules/flask-wtf/default.nix      | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/flask-wtf/default.nix b/pkgs/development/python-modules/flask-wtf/default.nix
index 4954f19f91de..d8df303a8f8c 100644
--- a/pkgs/development/python-modules/flask-wtf/default.nix
+++ b/pkgs/development/python-modules/flask-wtf/default.nix
@@ -1,24 +1,30 @@
 { lib
-, fetchPypi
-, fetchpatch
+, fetchFromGitHub
 , buildPythonPackage
 , flask
 , itsdangerous
 , wtforms
 , email-validator
 , pytestCheckHook
+, hatchling
 }:
 
 buildPythonPackage rec {
   pname = "flask-wtf";
-  version = "1.1.1";
+  version = "1.2.1";
+  pyproject = true;
 
-  src = fetchPypi {
-    pname = "Flask-WTF";
-    inherit version;
-    hash = "sha256-QcQkTprmJtY77UKuR4W5Bme4hbFTXVpAleH2MGDRKqk=";
+  src = fetchFromGitHub {
+    owner = "lepture";
+    repo = "flask-wtf";
+    rev = "v${version}";
+    sha256 = "sha256-FU82oGIL6X9/29FPZ87ModNKjLtJuR1lQ2mM1facNls=";
   };
 
+  nativeBuildInputs = [
+    hatchling
+  ];
+
   propagatedBuildInputs = [
     flask
     itsdangerous
