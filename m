From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.contextvars: drop
Date: Sat, 10 Dec 2022 09:52:36 +0000
Message-ID: <205430.patch.380af694c280@nixpkgs.nixlore.dev>
In-Reply-To: <205430@nixpkgs.nixlore.dev>
References: <205430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205430/commits/380af694c2803f7bbdb695651646f2fb15371560
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only required on python36, which was dropped a while ago.
---
 .../python-modules/aiocontextvars/default.nix |  3 ---
 .../python-modules/contextvars/default.nix    | 21 -------------------
 .../python-modules/sniffio/default.nix        |  4 +---
 .../python-modules/thinc/default.nix          |  5 +----
 .../python-modules/trio/default.nix           |  5 ++---
 .../python-modules/twisted/default.nix        |  2 --
 pkgs/top-level/python-packages.nix            |  2 --
 7 files changed, 4 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/contextvars/default.nix

diff --git a/pkgs/development/python-modules/aiocontextvars/default.nix b/pkgs/development/python-modules/aiocontextvars/default.nix
index dc70baab9e5c..0ae4349afb4f 100644
--- a/pkgs/development/python-modules/aiocontextvars/default.nix
+++ b/pkgs/development/python-modules/aiocontextvars/default.nix
@@ -4,10 +4,8 @@
 , pytest-runner
 , pytest
 , pytest-asyncio
-, contextvars
 , sqlalchemy
 , isPy27
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -33,7 +31,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     sqlalchemy
-  ] ++ lib.optionals (pythonOlder "3.7") [ contextvars ];
 
   checkPhase = ''
     pytest
diff --git a/pkgs/development/python-modules/contextvars/default.nix b/pkgs/development/python-modules/contextvars/default.nix
deleted file mode 100644
index 1eda85a6ffe2..000000000000
--- a/pkgs/development/python-modules/contextvars/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, isPy36, immutables }:
-
-buildPythonPackage rec {
-  pname = "contextvars";
-  version = "2.4";
-  disabled = !isPy36;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f38c908aaa59c14335eeea12abea5f443646216c4e29380d7bf34d2018e2c39e";
-  };
-
-  propagatedBuildInputs = [ immutables ];
-
-  meta = {
-    description = "A backport of the Python 3.7 contextvars module for Python 3.6";
-    homepage = "https://github.com/MagicStack/contextvars";
-    license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ catern ];
-  };
-}
diff --git a/pkgs/development/python-modules/sniffio/default.nix b/pkgs/development/python-modules/sniffio/default.nix
index 86e37168c899..bc2cd66b0a33 100644
--- a/pkgs/development/python-modules/sniffio/default.nix
+++ b/pkgs/development/python-modules/sniffio/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, lib, fetchPypi, glibcLocales, isPy3k, contextvars
+{ buildPythonPackage, lib, fetchPypi, glibcLocales, isPy3k
 , pythonOlder, pytest, curio
 }:
 
@@ -15,8 +15,6 @@ buildPythonPackage rec {
 
   buildInputs = [ glibcLocales ];
 
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.7") [ contextvars ];
-
   checkInputs = [ pytest curio ];
 
   checkPhase = ''
diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
index 2ef4fe86c2fe..1a43bcbbc4ed 100644
--- a/pkgs/development/python-modules/thinc/default.nix
+++ b/pkgs/development/python-modules/thinc/default.nix
@@ -5,7 +5,6 @@
 , buildPythonPackage
 , catalogue
 , confection
-, contextvars
 , CoreFoundation
 , CoreGraphics
 , CoreVideo
@@ -33,7 +32,7 @@ buildPythonPackage rec {
   version = "8.1.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
@@ -64,8 +63,6 @@ buildPythonPackage rec {
     wasabi
   ] ++ lib.optionals (pythonOlder "3.8") [
     typing-extensions
-  ] ++ lib.optionals (pythonOlder "3.7") [
-    contextvars
   ];
 
   checkInputs = [
diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
index dde139103454..7bbfb6f2ca9c 100644
--- a/pkgs/development/python-modules/trio/default.nix
+++ b/pkgs/development/python-modules/trio/default.nix
@@ -4,7 +4,6 @@
 , async_generator
 , idna
 , outcome
-, contextvars
 , pytestCheckHook
 , pyopenssl
 , trustme
@@ -19,7 +18,7 @@
 buildPythonPackage rec {
   pname = "trio";
   version = "0.21.0";
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
@@ -33,7 +32,7 @@ buildPythonPackage rec {
     idna
     outcome
     sniffio
-  ] ++ lib.optionals (pythonOlder "3.7") [ contextvars ];
+  ];
 
   # tests are failing on Darwin
   doCheck = !stdenv.isDarwin;
diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index 9b0f39e050e2..f77dcc001089 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -10,7 +10,6 @@
 , automat
 , bcrypt
 , constantly
-, contextvars
 , cryptography
 , git
 , glibcLocales
@@ -139,7 +138,6 @@ buildPythonPackage rec {
     optional-dependencies = rec {
       conch = [ appdirs bcrypt cryptography pyasn1 ];
       conch_nacl = conch ++ [ pynacl ];
-      contextvars = lib.optionals (pythonOlder "3.7") [ contextvars ];
       http2 = [ h2 priority ];
       serial = [ pyserial ];
       tls = [ idna pyopenssl service-identity ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58ed1ce99999..1d4279cc6646 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1956,8 +1956,6 @@ self: super: with self; {
 
   contextlib2 = callPackage ../development/python-modules/contextlib2 { };
 
-  contextvars = callPackage ../development/python-modules/contextvars { };
-
   contexttimer = callPackage ../development/python-modules/contexttimer { };
 
   convertdate = callPackage ../development/python-modules/convertdate { };
