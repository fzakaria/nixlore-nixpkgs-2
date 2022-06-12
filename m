From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyjwt: fix CVE-2022-29217
Date: Sun, 12 Jun 2022 00:47:33 +0000
Message-ID: <177351.patch.27eaaaec26c1@nixpkgs.nixlore.dev>
In-Reply-To: <177351@nixpkgs.nixlore.dev>
References: <177351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177351/commits/27eaaaec26c11c77cb3a5c287a3c875f68971a11
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 764759283dde59447ddab13c855c63677d8390cb)
---
 pkgs/development/python-modules/pyjwt/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
index 4617869988f6..63de37e5f5a6 100644
--- a/pkgs/development/python-modules/pyjwt/default.nix
+++ b/pkgs/development/python-modules/pyjwt/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , cryptography
 , ecdsa
 , pytest-cov
@@ -19,6 +20,18 @@ buildPythonPackage rec {
     sha256 = "sha256-+6ROeJi7yhYKKytQH0koJPyDgkhdOm8Rul0MGTfOYTA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-29217.patch";
+      url = "https://github.com/jpadilla/pyjwt/commit/9c528670c455b8d948aff95ed50e22940d1ad3fc.patch";
+      excludes = [
+        ".gitignore"
+        "jwt/__init__.py" # changes version
+      ];
+      hash = "sha256-9fgCn2Pb3q72c4w5utP16KhDsAe50EnHd7Z57Zrj7wA=";
+    })
+  ];
+
   propagatedBuildInputs = [
     cryptography
     ecdsa
