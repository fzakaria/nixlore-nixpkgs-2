From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.cleo: fix CVE-2022-42966
Date: Mon, 28 Nov 2022 16:54:42 +0000
Message-ID: <203477.patch.19bc1f31d934@nixpkgs.nixlore.dev>
In-Reply-To: <203477@nixpkgs.nixlore.dev>
References: <203477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203477/commits/19bc1f31d9343cab9c4116a4a5f8d6c0f83faecf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cleo/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/cleo/default.nix b/pkgs/development/python-modules/cleo/default.nix
index e81ff175d533..b0716b7e2f39 100644
--- a/pkgs/development/python-modules/cleo/default.nix
+++ b/pkgs/development/python-modules/cleo/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , crashtest
 , poetry-core
 , pylev
@@ -20,6 +21,15 @@ buildPythonPackage rec {
     hash = "sha256-FtGGIRF/tA2OWEjkCFwa1HHg6VY+5E5mAiJC/zjUC1g=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-42966.patch";
+      url = "https://github.com/python-poetry/cleo/commit/b5b9a04d2caf58bf7cf94eb7ae4a1ebbe60ea455.patch";
+      relative = "src";
+      hash = "sha256-nMmRipgQC/w4GIV+VHgKx1xmPm4j+4tR980sROmbfnM=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace 'crashtest = "^0.3.1"' 'crashtest = "*"'
