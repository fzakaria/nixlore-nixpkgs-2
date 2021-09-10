From: "Geoff Reedy" <geoff@programmer-monk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] mkshell: small fix for #137005 (#137105)
Date: Fri, 10 Sep 2021 16:33:49 +0000
Message-ID: <137297.patch.c524608dca14@nixpkgs.nixlore.dev>
In-Reply-To: <137297@nixpkgs.nixlore.dev>
References: <137297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137297/commits/c524608dca14c8716eaefa88d2aa8c757af48daa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow accidentally left out the lib.flatten from mergeInputs. Without it, subtractLists won't ever remove anything from the inputs since the inputs will be a list of lists.
---
 pkgs/build-support/mkshell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
index f85a11394cb5..27ee7e322624 100644
--- a/pkgs/build-support/mkshell/default.nix
+++ b/pkgs/build-support/mkshell/default.nix
@@ -16,7 +16,7 @@
 let
   mergeInputs = name:
     (attrs.${name} or []) ++
-    (lib.subtractLists inputsFrom (lib.catAttrs name inputsFrom));
+    (lib.subtractLists inputsFrom (lib.flatten (lib.catAttrs name inputsFrom)));
 
   rest = builtins.removeAttrs attrs [
     "packages"
