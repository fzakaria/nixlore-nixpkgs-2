From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pygit2: pin libgit2 to libgit2, run tests again
Date: Mon, 17 Jul 2023 14:12:58 +0000
Message-ID: <243981.patch.de3e686cc895@nixpkgs.nixlore.dev>
In-Reply-To: <243981@nixpkgs.nixlore.dev>
References: <243981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243981/commits/de3e686cc895d81d6fa53f60463bb4eb6db9677e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygit2/default.nix         | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pygit2/default.nix b/pkgs/development/python-modules/pygit2/default.nix
index 0ce6dc642448..e7360816691d 100644
--- a/pkgs/development/python-modules/pygit2/default.nix
+++ b/pkgs/development/python-modules/pygit2/default.nix
@@ -4,6 +4,7 @@
 , cacert
 , cached-property
 , cffi
+, fetchFromGitHub
 , fetchPypi
 , isPyPy
 , libgit2
@@ -12,6 +13,19 @@
 , pythonOlder
 }:
 
+let
+  libgit2' = libgit2.overrideAttrs (_: rec {
+    version = "1.6.4";
+
+    src = fetchFromGitHub {
+      owner = "libgit2";
+      repo = "libgit2";
+      rev = "v${version}";
+      hash = "sha256-lW3mokVKsbknVj2xsxEbeZH4IdKZ0aIgGutzenS0Eh0=";
+    };
+  });
+in
+
 buildPythonPackage rec {
   pname = "pygit2";
   version = "1.12.2";
@@ -29,7 +43,7 @@ buildPythonPackage rec {
   '';
 
   buildInputs = [
-    libgit2
+    libgit2'
   ];
 
   propagatedBuildInputs = [
@@ -58,14 +72,6 @@ buildPythonPackage rec {
   # https://github.com/NixOS/nixpkgs/pull/72544#issuecomment-582674047
   SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
-  # setup.py check is broken
-  # https://github.com/libgit2/pygit2/issues/868
-  dontUseSetuptoolsCheck = true;
-
-  # TODO: Test collection is failing
-  # https://github.com/NixOS/nixpkgs/pull/72544#issuecomment-582681068
-  doCheck = false;
-
   pythonImportsCheck = [
     "pygit2"
   ];
