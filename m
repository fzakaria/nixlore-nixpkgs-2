From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] zfs-replicate: remove useless pytest-runner, coverage collecting and mypy linter
Date: Tue, 06 Jun 2023 11:53:18 +0000
Message-ID: <236265.patch.f1e5f1b2bc1a@nixpkgs.nixlore.dev>
In-Reply-To: <236265@nixpkgs.nixlore.dev>
References: <236265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236265/commits/f1e5f1b2bc1a462dc4d2cfafbf159afd82f277b9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/zfs-replicate/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
index 60a3d1b90120..94cb3790a567 100644
--- a/pkgs/tools/backup/zfs-replicate/default.nix
+++ b/pkgs/tools/backup/zfs-replicate/default.nix
@@ -1,5 +1,5 @@
-{ buildPythonApplication, click, fetchPypi, hypothesis, mypy, pytest
-, pytest-cov, pytest-runner, lib, stringcase
+{ buildPythonApplication, click, fetchPypi, hypothesis, pytest
+, lib, stringcase
 }:
 
 buildPythonApplication rec {
@@ -11,15 +11,14 @@ buildPythonApplication rec {
     sha256 = "b2cb9d4670a6e12d14a446c10d857862e91af6e4526f607e08b41bde89953bb8";
   };
 
+  postPatch = ''
+    sed -i setup.cfg \
+      -e '/--cov.*/d'
+  '';
+
   nativeCheckInputs = [
     hypothesis
-    mypy
     pytest
-    pytest-cov
-  ];
-
-  buildInputs = [
-    pytest-runner
   ];
 
   propagatedBuildInputs = [
