From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3.pkgs.cucumber-tag-expressions: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:08 +0000
Message-ID: <150251.patch.fde263a0881a@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/fde263a0881a9680d2524aba272ea86f732a67a2
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../cucumber-tag-expressions/default.nix               | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
index f286cd4a7f02..e9a93560327d 100644
--- a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
@@ -1,12 +1,14 @@
-{ lib, fetchPypi, buildPythonPackage, pytest, pytest-html }:
+{ lib, fetchFromGitHub, buildPythonPackage, pytest, pytest-html }:
 
 buildPythonPackage rec {
   pname = "cucumber-tag-expressions";
   version = "4.1.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "e314d5fed6eebb2f90380271f562248fb15e18636764faf40f4dde4b28b1f960";
+  src = fetchFromGitHub {
+     owner = "cucumber";
+     repo = "tag-expressions-python";
+     rev = "v4.1.0";
+     sha256 = "0iyx0mwhbikhmrhwh1i9z95igj6hsz5sa3vgxxamyy0ldzzc4s9m";
   };
 
   checkInputs = [ pytest pytest-html ];
