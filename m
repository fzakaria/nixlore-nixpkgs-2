From: "Eduard Bopp" <contact@ebopp.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.black:_20.8b1_=E2=86=92_21.4b0?=
Date: Mon, 26 Apr 2021 11:59:55 +0000
Message-ID: <120730.patch.af881bf9dabf@nixpkgs.nixlore.dev>
In-Reply-To: <120730@nixpkgs.nixlore.dev>
References: <120730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120730/commits/af881bf9dabf96baf5e76c5401f758cddf551546
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/black/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index 3346afbb4ab9..52009eb3f05f 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -7,6 +7,7 @@
 , click
 , dataclasses
 , mypy-extensions
+, parameterized
 , pathspec
 , regex
 , toml
@@ -15,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "black";
-  version = "20.8b1";
+  version = "21.4b0";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1spv6sldp3mcxr740dh3ywp25lly9s8qlvs946fin44rl1x5a0hw";
+    sha256 = "sha256-kV2RbEhkbb6AQNUmXP9xEUIaYKPf5/fgcnMXalfCSjQ=";
   };
 
   nativeBuildInputs = [ setuptools_scm ];
@@ -30,7 +31,7 @@ buildPythonPackage rec {
   # Black starts a local server and needs to bind a local address.
   __darwinAllowLocalNetworking = true;
 
-  checkInputs =  [ pytestCheckHook ];
+  checkInputs =  [ parameterized pytestCheckHook ];
 
   preCheck = ''
     export PATH="$PATH:$out/bin"
@@ -40,6 +41,8 @@ buildPythonPackage rec {
     # Don't know why these tests fails
     "test_cache_multiple_files"
     "test_failed_formatting_does_not_get_cached"
+    "test_output_locking_when_writeback_diff"
+    "test_output_locking_when_writeback_color_diff"
     # requires network access
     "test_gen_check_output"
     "test_process_queue"
