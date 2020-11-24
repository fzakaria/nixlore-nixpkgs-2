From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] backblaze-b2: 2.0.2 -> 2.1.0
Date: Tue, 24 Nov 2020 21:37:42 +0000
Message-ID: <104807.patch.6fbb17f1c5a0@nixpkgs.nixlore.dev>
In-Reply-To: <104807@nixpkgs.nixlore.dev>
References: <104807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104807/commits/6fbb17f1c5a0caeecc59bda16278a4ac1b24ffcd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/backblaze-b2/default.nix            | 23 ++++++++-----------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
index 46e54465ab67..fb901e924f81 100644
--- a/pkgs/development/tools/backblaze-b2/default.nix
+++ b/pkgs/development/tools/backblaze-b2/default.nix
@@ -1,34 +1,29 @@
-{
-  fetchFromGitHub,
-  lib,
-  python3Packages,
-}:
+{ fetchFromGitHub, lib, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
   pname = "backblaze-b2";
-  version = "2.0.2";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "Backblaze";
     repo = "B2_Command_Line_Tool";
     rev = "v${version}";
-    sha256 = "00zs0a580vvfm2w4ja68mc46360p475wlgagjkq1hi4m8s4qwd75";
+    sha256 = "1kkpvxqgh5pw4kr8lh5gy9d7960hv9zvajbjiqhj6xgykwbpbgmq";
   };
 
   propagatedBuildInputs = with python3Packages; [
     b2sdk
     class-registry
+    phx-class-registry
     setuptools
   ];
 
-  checkInputs = with python3Packages; [
-    nose
-  ];
+  checkInputs = with python3Packages; [ pytestCheckHook ];
 
-  # doCheck = false;
-  checkPhase = ''
-    nosetests
-  '';
+  disabledTests = [
+    "test_files_headers"
+    "test_integration"
+  ];
 
   postInstall = ''
     mv "$out/bin/b2" "$out/bin/backblaze-b2"
