From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyjwt: fix CVE-2022-29217
Date: Sat, 11 Jun 2022 17:39:18 +0000
Message-ID: <177316.patch.764759283dde@nixpkgs.nixlore.dev>
In-Reply-To: <177316@nixpkgs.nixlore.dev>
References: <177316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177316/commits/764759283dde59447ddab13c855c63677d8390cb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjwt/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
index 8212d097aa80..748ae1457f41 100644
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
     sha256 = "sha256-uIi01W8G9tzXdyEMM05pxze+dHVdPl6e4/5n3Big7kE=";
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
