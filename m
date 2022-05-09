From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.treq: fix aarch64-darwin
Date: Mon, 09 May 2022 01:34:20 +0000
Message-ID: <172117.patch.284d3abe296d@nixpkgs.nixlore.dev>
In-Reply-To: <172117@nixpkgs.nixlore.dev>
References: <172117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172117/commits/284d3abe296d028540d242e09d32c7836174bead
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/treq/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/treq/default.nix b/pkgs/development/python-modules/treq/default.nix
index 1902a578ec2b..9eefede4c7c4 100644
--- a/pkgs/development/python-modules/treq/default.nix
+++ b/pkgs/development/python-modules/treq/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , fetchPypi
 , buildPythonPackage
 , requests
@@ -27,6 +28,11 @@ buildPythonPackage rec {
     twisted
   ];
 
+  preCheck = lib.optionalString (stdenv.hostPlatform.system == "aarch64-darwin") ''
+    # fails with: Cannot allocate write+execute memory for ffi.callback().
+    rm src/treq/test/test_treq_integration.py
+  '';
+
   checkPhase = ''
     trial treq
   '';
