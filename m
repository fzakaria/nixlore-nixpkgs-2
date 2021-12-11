From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3.pkgs.click-threading: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:43 +0000
Message-ID: <150251.patch.a88e37f3cef3@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/a88e37f3cef371889d13cca45aa95921e5c654c7
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/click-threading/default.nix         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/click-threading/default.nix b/pkgs/development/python-modules/click-threading/default.nix
index 529ee08e4f8e..eb6df02608e3 100644
--- a/pkgs/development/python-modules/click-threading/default.nix
+++ b/pkgs/development/python-modules/click-threading/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pytest
 , click
 , isPy3k
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   pname = "click-threading";
   version = "0.5.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-rc/mI8AqWVwQfDFAcvZ6Inj+TrQLcsDRoskDzHivNDk=";
+  src = fetchFromGitHub {
+     owner = "click-contrib";
+     repo = "click-threading";
+     rev = "0.5.0";
+     sha256 = "185pzw12ap7wrjpyxhsyrkhh7i1l5qclaa3zlpn8qvm39fz0kjni";
   };
 
   checkInputs = [ pytest ];
