From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsWithPackages: move packages' info files to share/info/
Date: Tue, 18 Apr 2023 14:49:12 +0000
Message-ID: <226870.patch.7290ce80fdb6@nixpkgs.nixlore.dev>
In-Reply-To: <226870@nixpkgs.nixlore.dev>
References: <226870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226870/commits/7290ce80fdb6d15e90972569caa31d8508da1e42
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/emacs/elpa.nix  | 5 +++++
 pkgs/build-support/emacs/melpa.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/build-support/emacs/elpa.nix b/pkgs/build-support/emacs/elpa.nix
index f7027dc499d8..9d2479d74062 100644
--- a/pkgs/build-support/emacs/elpa.nix
+++ b/pkgs/build-support/emacs/elpa.nix
@@ -30,6 +30,11 @@ import ./generic.nix { inherit lib stdenv emacs texinfo writeText gcc; } ({
         -f elpa2nix-install-package \
         "$src" "$out/share/emacs/site-lisp/elpa"
 
+    mkdir -p $out/share/info
+    find $out/share/emacs/site-lisp/elpa \
+      \( -name '*.info' -or -name 'dir' \) \
+      -exec mv '{}' $out/share/info \;
+
     runHook postInstall
   '';
 
diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
index 85bc8aa37b3a..6e05b6a9d068 100644
--- a/pkgs/build-support/emacs/melpa.nix
+++ b/pkgs/build-support/emacs/melpa.nix
@@ -101,6 +101,11 @@ import ./generic.nix { inherit lib stdenv emacs texinfo writeText gcc; } ({
         -f elpa2nix-install-package \
         "$archive" "$out/share/emacs/site-lisp/elpa"
 
+    mkdir -p $out/share/info
+    find $out/share/emacs/site-lisp/elpa \
+      \( -name '*.info' -or -name 'dir' \) \
+      -exec mv '{}' $out/share/info \;
+
     runHook postInstall
   '';
 
