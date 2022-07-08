From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/65] Revert "python310Packages.pyjwt: fix CVE-2022-29217"
Date: Fri, 08 Jul 2022 18:25:12 +0000
Message-ID: <180752.patch.389babbdd4c5@nixpkgs.nixlore.dev>
In-Reply-To: <180752@nixpkgs.nixlore.dev>
References: <180752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180752/commits/389babbdd4c5cc5090733c0578b4ec98ab2b8d56
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 764759283dde59447ddab13c855c63677d8390cb.

The next commit will upgrade to pyjwt-2.4, which is not affected by the
CVE.
---
 pkgs/development/python-modules/pyjwt/default.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
index 748ae1457f41..8212d097aa80 100644
--- a/pkgs/development/python-modules/pyjwt/default.nix
+++ b/pkgs/development/python-modules/pyjwt/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , cryptography
 , ecdsa
 , pytest-cov
@@ -20,18 +19,6 @@ buildPythonPackage rec {
     sha256 = "sha256-uIi01W8G9tzXdyEMM05pxze+dHVdPl6e4/5n3Big7kE=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2022-29217.patch";
-      url = "https://github.com/jpadilla/pyjwt/commit/9c528670c455b8d948aff95ed50e22940d1ad3fc.patch";
-      excludes = [
-        ".gitignore"
-        "jwt/__init__.py" # changes version
-      ];
-      hash = "sha256-9fgCn2Pb3q72c4w5utP16KhDsAe50EnHd7Z57Zrj7wA=";
-    })
-  ];
-
   propagatedBuildInputs = [
     cryptography
     ecdsa
