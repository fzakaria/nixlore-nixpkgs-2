From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildPythonPackage: use meta.broken for disabled packages
Date: Sat, 02 Oct 2021 22:21:16 +0000
Message-ID: <140325.patch.534672b3e1f8@nixpkgs.nixlore.dev>
In-Reply-To: <140325@nixpkgs.nixlore.dev>
References: <140325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140325/commits/534672b3e1f8aeb80ef09352c8a7c48dc4970abd
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to override the `disabled` attribute with
`overridePythonAttrs`.
---
 .../interpreters/python/mk-python-derivation.nix           | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 963073df6200..3bc8bc01b205 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -97,12 +97,6 @@
 
 , ... } @ attrs:
 
-
-# Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
-if disabled
-then throw "${name} not supported for interpreter ${python.executable}"
-else
-
 let
   inherit (python) stdenv;
 
@@ -176,6 +170,7 @@ let
       # default to python's platforms
       platforms = python.meta.platforms;
       isBuildPythonPackage = python.meta.platforms;
+      broken = lib.optionalString disabled "interpreter ${python.executable} is not supported by this version";
     } // lib.optionalAttrs (attrs?pname) {
       mainProgram = attrs.pname;
     } // meta;
