From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] melpa2nix: Ignore large file warnings
Date: Sun, 19 Dec 2021 17:05:14 +0000
Message-ID: <151344.patch.18fd02912585@nixpkgs.nixlore.dev>
In-Reply-To: <151344@nixpkgs.nixlore.dev>
References: <151344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151344/commits/18fd02912585f41695aa0d13bcfcf535e54d3012
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we haven't encountered any problems related to this in MELPA
it's just a matter of time (this just happened for an ELPA package
(phps-mode)).

(cherry picked from commit 4192dce5385453340ee6ba0dc664ddbfa99d55b5)
---
 pkgs/build-support/emacs/melpa2nix.el | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/emacs/melpa2nix.el b/pkgs/build-support/emacs/melpa2nix.el
index bd2aadd5aeb5..383423af0818 100644
--- a/pkgs/build-support/emacs/melpa2nix.el
+++ b/pkgs/build-support/emacs/melpa2nix.el
@@ -8,6 +8,9 @@
 (setq package-build-archive-dir (expand-file-name "packages/"))
 (setq package-build-recipes-dir (expand-file-name "recipes/"))
 
+;; Allow installing package tarfiles larger than 10MB
+(setq large-file-warning-threshold nil)
+
 (defun melpa2nix-build-package ()
   (if (not noninteractive)
       (error "`melpa2nix-build-package' is to be used only with -batch"))
