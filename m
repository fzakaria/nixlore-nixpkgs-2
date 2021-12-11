From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3.pkgs.chardet: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:34 +0000
Message-ID: <150251.patch.0317a6394c9e@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/0317a6394c9e7414234a2abb6272d9232b41806d
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/chardet/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/chardet/default.nix b/pkgs/development/python-modules/chardet/default.nix
index 7753d6ccfdeb..b78052dd78de 100644
--- a/pkgs/development/python-modules/chardet/default.nix
+++ b/pkgs/development/python-modules/chardet/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , hypothesis
 , pythonOlder
 , pytestCheckHook
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   version = "4.0.0";
   disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-DW9ToV20Eg8rCMlPEefZPSyRHuEYtrMKBOw+6DEBefo=";
+  src = fetchFromGitHub {
+     owner = "chardet";
+     repo = "chardet";
+     rev = "4.0.0";
+     sha256 = "0c9jzwya4mll9hv4zad27d1nnj9p0x8g4ficx3km33v61wrjj4qk";
   };
 
   checkInputs = [
