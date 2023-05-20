From: "jarkad" <jarkad@jarkad.net.eu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nbxmpp: 4.0.1 -> 4.2.2
Date: Sat, 20 May 2023 19:46:36 +0000
Message-ID: <233080.patch.58228cf8b225@nixpkgs.nixlore.dev>
In-Reply-To: <233080@nixpkgs.nixlore.dev>
References: <233080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233080/commits/58228cf8b22560282a7f4f3d8e5a9f68a4326798
X-GitHub-Login: jarkad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbxmpp/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
index 68d3ca60342a..bd8691857fa8 100644
--- a/pkgs/development/python-modules/nbxmpp/default.nix
+++ b/pkgs/development/python-modules/nbxmpp/default.nix
@@ -8,12 +8,13 @@
 , precis-i18n
 , pygobject3
 , pyopenssl
+, setuptools
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "nbxmpp";
-  version = "4.0.1";
+  version = "4.2.2";
 
   disabled = pythonOlder "3.10";
 
@@ -22,9 +23,11 @@ buildPythonPackage rec {
     owner = "gajim";
     repo = "python-nbxmpp";
     rev = version;
-    hash = "sha256-PL+qNxeNubGSLqSci4uhRWtOIqs10p+A1VPfTwCLu84=";
+    hash = "sha256-ZTX8plcsO4zE7ruLtWIvsagQUvwPHuKdPKRwCrFwvgc=";
   };
 
+  format = "pyproject";
+
   nativeBuildInputs = [
     # required for pythonImportsCheck otherwise libsoup cannot be found
     gobject-introspection
@@ -40,6 +43,7 @@ buildPythonPackage rec {
     libsoup_3
     pygobject3
     pyopenssl
+    setuptools
   ];
 
   nativeCheckInputs = [
