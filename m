From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python310Packages.joblib: disable test which doesn't emit warning in python3.10
Date: Wed, 23 Mar 2022 08:20:33 +0000
Message-ID: <165406.patch.17dab50baa5c@nixpkgs.nixlore.dev>
In-Reply-To: <165406@nixpkgs.nixlore.dev>
References: <165406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165406/commits/17dab50baa5c93737f38e4bda24d05d35a19c65a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/joblib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
index 2b011f56c1e8..80ce4de2b9fe 100644
--- a/pkgs/development/python-modules/joblib/default.nix
+++ b/pkgs/development/python-modules/joblib/default.nix
@@ -1,4 +1,5 @@
 { lib
+, pythonAtLeast
 , pythonOlder
 , buildPythonPackage
 , fetchPypi
@@ -30,6 +31,9 @@ buildPythonPackage rec {
     "test_parallel_call_cached_function_defined_in_jupyter" # jupyter not available during tests
   ] ++ lib.optionals stdenv.isDarwin [
     "test_dispatch_multiprocessing" # test_dispatch_multiprocessing is broken only on Darwin.
+  ] ++ lib.optionals (pythonAtLeast "3.10") [
+    # expected warning doesn't trigger in 3.10
+    "test_nested_parallel_warnings"
   ];
 
   meta = with lib; {
