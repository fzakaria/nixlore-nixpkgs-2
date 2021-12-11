From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3.pkgs.aws-adfs: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:04:53 +0000
Message-ID: <150251.patch.41153bb98980@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/41153bb98980467763edd76796ac4215bba1c572
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/aws-adfs/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aws-adfs/default.nix b/pkgs/development/python-modules/aws-adfs/default.nix
index 461ce9d90d9d..9d137a205bbc 100644
--- a/pkgs/development/python-modules/aws-adfs/default.nix
+++ b/pkgs/development/python-modules/aws-adfs/default.nix
@@ -3,7 +3,7 @@
 , buildPythonPackage
 , click
 , configparser
-, fetchPypi
+, fetchFromGitHub
 , fido2
 , glibcLocales
 , isPy27
@@ -20,9 +20,11 @@ buildPythonPackage rec {
   version = "1.24.5";
   disabled = isPy27;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "6a78bd31477ea9988166215ae86abcbfe1413bee20373ecdf0dd170b7290db55";
+  src = fetchFromGitHub {
+     owner = "venth";
+     repo = "aws-adfs";
+     rev = "1.24.5";
+     sha256 = "03h4xfz83kyy8w5l8b1x00yj9rvncl28gpqwd92yqagl628cfx14";
   };
 
   propagatedBuildInputs = [
