From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Sat, 01 May 2021 08:46:21 +0000
Message-ID: <121374.patch.6a85c1d2fdf2@nixpkgs.nixlore.dev>
In-Reply-To: <121374@nixpkgs.nixlore.dev>
References: <121374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121374/commits/6a85c1d2fdf2bc24144917fa368a3de55d44c76b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/backblaze-b2/default.nix            | 33 ++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
index 446d54f90ca4..8a6539b5eee3 100644
--- a/pkgs/development/tools/backblaze-b2/default.nix
+++ b/pkgs/development/tools/backblaze-b2/default.nix
@@ -1,28 +1,53 @@
-{ fetchFromGitHub, lib, python3Packages }:
+{ lib
+, fetchFromGitHub
+, python3Packages
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "backblaze-b2";
-  version = "2.1.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "Backblaze";
     repo = "B2_Command_Line_Tool";
     rev = "v${version}";
-    sha256 = "1kkpvxqgh5pw4kr8lh5gy9d7960hv9zvajbjiqhj6xgykwbpbgmq";
+    sha256 = "sha256-KUdDwxVFO4QJ+hKcCWYaxksw9wC67PLmYimrfP++WfQ=";
   };
 
+  nativeBuildInputs = with python3Packages; [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     b2sdk
     class-registry
+    docutils
     phx-class-registry
+    rst2ansi
     setuptools
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
   ];
 
-  checkInputs = with python3Packages; [ pytestCheckHook ];
+  checkInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace 'setuptools_scm<6.0' 'setuptools_scm' \
+      --replace "use_scm_version=True," 'version="${version}",'
+    substituteInPlace requirements.txt \
+      --replace "arrow>=0.8.0,<1.0.0" "arrow"
+  '';
 
   disabledTests = [
     "test_files_headers"
     "test_integration"
+    # arrow > 1.0.2 has breaking changes, https://github.com/Backblaze/B2_Command_Line_Tool/issues/687
+    "test_parse_millis_from_float_timestamp"
+    "test_sync_exclude_if_modified_after_exact"
+    "test_sync_exclude_if_modified_after_in_range"
   ];
 
   postInstall = ''
