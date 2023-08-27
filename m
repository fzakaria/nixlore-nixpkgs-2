From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkPulumiPackage: remove Python version test
Date: Sun, 27 Aug 2023 09:28:25 +0000
Message-ID: <251745.patch.8f83f3a4fc20@nixpkgs.nixlore.dev>
In-Reply-To: <251745@nixpkgs.nixlore.dev>
References: <251745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251745/commits/8f83f3a4fc20e71eabb4d67e4a7e27c57ad2ba85
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have pip in the sandbox anymore and this should be covered
by the build tools anyway.
---
 pkgs/tools/admin/pulumi-packages/base.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/tools/admin/pulumi-packages/base.nix b/pkgs/tools/admin/pulumi-packages/base.nix
index 001a247379bc3..035c3e2976da4 100644
--- a/pkgs/tools/admin/pulumi-packages/base.nix
+++ b/pkgs/tools/admin/pulumi-packages/base.nix
@@ -55,17 +55,6 @@ let
             setup.py
         '';
 
-        # Auto-generated; upstream does not have any tests.
-        # Verify that the version substitution works
-        checkPhase = ''
-          runHook preCheck
-
-          pip show "${pname}" | grep "Version: ${version}" > /dev/null \
-            || (echo "ERROR: Version substitution seems to be broken"; exit 1)
-
-          runHook postCheck
-        '';
-
         pythonImportsCheck = [
           (builtins.replaceStrings [ "-" ] [ "_" ] pname)
         ];
