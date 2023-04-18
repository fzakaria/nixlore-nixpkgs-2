From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacsWithPackages: don't consider Emacs an Emacs' package
Date: Tue, 18 Apr 2023 14:49:11 +0000
Message-ID: <226870.patch.99dba5ef8ff1@nixpkgs.nixlore.dev>
In-Reply-To: <226870@nixpkgs.nixlore.dev>
References: <226870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226870/commits/99dba5ef8ff1a87b09806231d41e68bb1d1b0a1d
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The final "emacs-with-packages" derivation contains files from both
"emacs-packages-deps" and "emacs" derivation. There is thus no need
for "emacs-packages-deps" to contain files from the "emacs"
derivation.
---
 pkgs/build-support/emacs/wrapper.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index bd7702ebb916..a8358798a8fd 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -79,6 +79,11 @@ runCommand
           local var="$1"; shift
           local propagatedBuildInputsFiles=("$@")
 
+          # Emacs isn't an Emacs package:
+          if [ "$pkg" = "$emacs" ]; then
+            return
+          fi
+
           # TODO(@Ericson2314): Restore using associative array once Darwin
           # nix-shell doesn't use impure bash. This should replace the O(n)
           # case with an O(1) hash map lookup, assuming bash is implemented
