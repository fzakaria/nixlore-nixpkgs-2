From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/66] python3Packages.datalad-next: fix sandboxed tests on darwin
Date: Sun, 13 Dec 2026 20:12:59 +0000
Message-ID: <601992.patch.67b2f40a1a2a@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/67b2f40a1a2aa49a423d6110f8bcbbd10e13af79
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datalad-next/default.nix          | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index aa66b2447cd7..b25feb618592 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   annexremote,
   buildPythonPackage,
   datalad-core,
@@ -66,6 +67,9 @@ buildPythonPackage {
     ];
   };
 
+  # Tests use ports on localhost
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     datalad-core
     git-annex
@@ -133,6 +137,14 @@ buildPythonPackage {
   ++ lib.optionals (pythonAtLeast "3.13") [
     # RuntimeError
     "test_tree_with_broken_symlinks"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Sandbox denies access to /etc/passwd
+    "test_download_error"
+    "test_download_length_error"
+    "test_download_local_bash"
+    "test_upload_local_bash"
+    "test_upload_local_bash_error"
   ];
 
   pythonImportsCheck = [ "datalad_next" ];
