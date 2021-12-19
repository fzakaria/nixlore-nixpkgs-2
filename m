From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs: Ignore large file warnings for native compilation
Date: Sun, 19 Dec 2021 17:05:13 +0000
Message-ID: <151344.patch.b7476e6176f6@nixpkgs.nixlore.dev>
In-Reply-To: <151344@nixpkgs.nixlore.dev>
References: <151344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151344/commits/b7476e6176f6e8102c84ed0dd89d7c285c30342c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was blocking building phps-mode with native compilation enabled.

(cherry picked from commit 9a86a53ec5104966717a4963e3f759304120e6c9)
---
 pkgs/build-support/emacs/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/emacs/generic.nix b/pkgs/build-support/emacs/generic.nix
index ef154982ad06..1b81dbcf9ed7 100644
--- a/pkgs/build-support/emacs/generic.nix
+++ b/pkgs/build-support/emacs/generic.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation ({
 
     find $out/share/emacs -type f -name '*.el' -print0 \
       | xargs -0 -n 1 -I {} -P $NIX_BUILD_CORES sh -c \
-          "emacs --batch -f batch-native-compile {} || true"
+          "emacs --batch --eval '(setq large-file-warning-threshold nil)' -f batch-native-compile {} || true"
   '';
 }
 
