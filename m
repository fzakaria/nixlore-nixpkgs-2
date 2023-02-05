From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python310Packages.duecredit: don't depend on setuptools
Date: Sun, 05 Feb 2023 07:41:18 +0000
Message-ID: <214700.patch.cda06aa9b4f8@nixpkgs.nixlore.dev>
In-Reply-To: <214700@nixpkgs.nixlore.dev>
References: <214700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214700/commits/cda06aa9b4f81aed0186795afec48c8008513a8f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency was removed in https://github.com/duecredit/duecredit/commit/c292f32.
---
 pkgs/development/python-modules/duecredit/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/duecredit/default.nix b/pkgs/development/python-modules/duecredit/default.nix
index d713e995169b..6e225df0fd90 100644
--- a/pkgs/development/python-modules/duecredit/default.nix
+++ b/pkgs/development/python-modules/duecredit/default.nix
@@ -7,7 +7,6 @@
 , vcrpy
 , citeproc-py
 , requests
-, setuptools
 , six
 }:
 
@@ -21,8 +20,7 @@ buildPythonPackage rec {
     sha256 = "f6192ce9315b35f6a67174761291e61d0831e496e8ff4acbc061731e7604faf8";
   };
 
-  # bin/duecredit requires setuptools at runtime
-  propagatedBuildInputs = [ citeproc-py requests setuptools six ];
+  propagatedBuildInputs = [ citeproc-py requests six ];
 
   nativeCheckInputs = [ pytest pytestCheckHook vcrpy ];
 
