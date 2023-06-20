From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] emacs: add back treeSitter passthru
Date: Tue, 20 Jun 2023 01:23:05 +0000
Message-ID: <238665.patch.9375b801a6bf@nixpkgs.nixlore.dev>
In-Reply-To: <238665@nixpkgs.nixlore.dev>
References: <238665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238665/commits/9375b801a6bfa4032c9d26b052600eed5925ec1c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ce789347789e66ab213978cd341c19dab463eab)
---
 pkgs/applications/editors/emacs/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index 2275cacea8bd..3d3b88e14c3d 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -388,6 +388,7 @@ mkDerivation (finalAttrs: (lib.optionalAttrs withNativeCompilation {
     tests = { inherit (nixosTests) emacs-daemon; };
     # Backwards compatibility aliases. Remove this at some point before 23.11 release cut-off.
     nativeComp = builtins.trace "emacs.passthru: nativeComp was renamed to withNativeCompilation and will be removed in 23.11" withNativeCompilation;
+    treeSitter = builtins.trace "emacs.passthru: treeSitter was renamed to withTreeSitter and will be removed in 23.11" withTreeSitter;
   };
 
   meta = {
