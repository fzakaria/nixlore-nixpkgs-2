From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] austin: run tests as part of checkPhase
Date: Mon, 31 Oct 2022 18:38:05 +0000
Message-ID: <198825.patch.d8c6b21d9100@nixpkgs.nixlore.dev>
In-Reply-To: <198825@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825/commits/d8c6b21d9100fa8d855806ec2b14be5d84aaca22
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/austin-python/default.nix    | 11 ++++++++---
 .../tools/profiling/austin/default.nix          | 17 ++++++++++++++---
 2 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/austin-python/default.nix b/pkgs/development/python-modules/austin-python/default.nix
index f59aaacb0129..6f6f0dd3995d 100644
--- a/pkgs/development/python-modules/austin-python/default.nix
+++ b/pkgs/development/python-modules/austin-python/default.nix
@@ -2,7 +2,7 @@
 , lib
 , buildPythonPackage
 
-, austin
+, austin ? null  # Avoid circular dependency between austin / austin-python.
 , fetchFromGitHub
 , hatchling
 , hatch-vcs
@@ -33,8 +33,11 @@ buildPythonPackage rec {
     # Fixup paths to dependencies usually found in PATH.
     substituteInPlace austin/tools/resolve.py \
       --replace '"addr2line"' '"${stdenv.cc.bintools}/bin/addr2line"'
-    substituteInPlace austin/__init__.py \
-      --replace 'return self.BINARY' 'return "${austin}/bin/austin"'
+    ${if austin == null then ""
+      else ''
+        substituteInPlace austin/__init__.py \
+          --replace 'return self.BINARY' 'return "${austin}/bin/austin"'
+      ''}
   '';
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -56,6 +59,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  doCheck = austin != null;
+
   pythonRelaxDeps = [ "protobuf" ];
 
   disabledTests = [
diff --git a/pkgs/development/tools/profiling/austin/default.nix b/pkgs/development/tools/profiling/austin/default.nix
index 32a9181f8c35..9765fd73e4ec 100644
--- a/pkgs/development/tools/profiling/austin/default.nix
+++ b/pkgs/development/tools/profiling/austin/default.nix
@@ -1,6 +1,7 @@
 { stdenv, lib, fetchFromGitHub, fetchpatch, testers
 , autoreconfHook, libbfd, libiberty, libunwind, zlib
 , austin  # For testVersion
+, python3Packages  # For austin-python
 }:
 
 stdenv.mkDerivation rec {
@@ -36,9 +37,19 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  # TODO: run test suite in checkPhase. This requires currently unavailable
-  # dependencies, and has some slightly annoying circular dependencies
-  # (uses austin-python).
+  checkInputs = with python3Packages; [
+    (austin-python.override { austin = null; })
+    flaky
+    pycparser
+    pytest
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    NIX_HARDENING_ENABLE="" NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -fPIC" \
+      pytest -k "not test_cli_permissions"
+  '';
 
   passthru = {
     tests.austin-version = testers.testVersion {
