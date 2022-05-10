From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "pythonPackages: set mainProgram to pname by default"
Date: Tue, 10 May 2022 01:29:33 +0000
Message-ID: <172268.patch.44d5d31d9843@nixpkgs.nixlore.dev>
In-Reply-To: <172268@nixpkgs.nixlore.dev>
References: <172268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172268/commits/44d5d31d98435036d445b224ee4d56055c6515b5
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's now the case that `nix run` checks `pname` as well as `name`, so
this is no longer needed. See:
https://github.com/NixOS/nix/commit/a2473823d748b0249804d393c739622146954d02

This reverts commit baf91ea7d9ffab6d1f95395b7c2f724a2e349698.
---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 963073df6200..4917b167046e 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -176,8 +176,6 @@ let
       # default to python's platforms
       platforms = python.meta.platforms;
       isBuildPythonPackage = python.meta.platforms;
-    } // lib.optionalAttrs (attrs?pname) {
-      mainProgram = attrs.pname;
     } // meta;
   } // lib.optionalAttrs (attrs?checkPhase) {
     # If given use the specified checkPhase, otherwise use the setup hook.
