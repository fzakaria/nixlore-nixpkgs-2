From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3.pkgs.auth0-python: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:04:50 +0000
Message-ID: <150251.patch.f0e0d4c63a9e@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/f0e0d4c63a9ec972fc0d7cb4ab360f0bdb1c6169
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/auth0-python/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/auth0-python/default.nix b/pkgs/development/python-modules/auth0-python/default.nix
index 224b8bec4015..466a30c9bf39 100644
--- a/pkgs/development/python-modules/auth0-python/default.nix
+++ b/pkgs/development/python-modules/auth0-python/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , mock
 , pyjwt
 , pytestCheckHook
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   pname = "auth0-python";
   version = "3.19.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "ed33557f252cf8b022b788ebd2b851c681979f200171498acde2b92d760db026";
+  src = fetchFromGitHub {
+     owner = "auth0";
+     repo = "auth0-python";
+     rev = "3.19.0";
+     sha256 = "0anplgppx9xcq8h8nacvfqwbcjv6p5yh8ksi07cw71p0qag4h103";
   };
 
   propagatedBuildInputs = [
