From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] elisp-packages/update-from-overlay: reorder
Date: Sun, 25 Sep 2022 05:34:36 +0000
Message-ID: <192853.patch.ac6fe2daaf06@nixpkgs.nixlore.dev>
In-Reply-To: <192853@nixpkgs.nixlore.dev>
References: <192853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192853/commits/ac6fe2daaf063746fa22ece9b354c18951988863
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is more convenient to download all files upfront, and then test and commit
them locally.
---
 .../editors/emacs/elisp-packages/update-from-overlay | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
index 80167084c555..a78b4a0d636c 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
@@ -24,14 +24,14 @@ commit_change() {
 }
 
 download_change "elpa/elpa-generated.nix"
-nix-instantiate ../../../../../ -A emacs.pkgs.elpaPackages --show-trace
-commit_change "elpa-packages" "elpa-generated.nix"
-
 download_change "melpa/recipes-archive-melpa.json"
+download_change "nongnu/nongnu-generated.nix"
+
+nix-instantiate --show-trace ../../../../../ -A emacs.pkgs.nongnuPackages
+nix-instantiate --show-trace ../../../../../ -A emacs.pkgs.elpaPackages
 nix-instantiate --show-trace ../../../../../ -A emacs.pkgs.melpaStablePackages
 nix-instantiate --show-trace ../../../../../ -A emacs.pkgs.melpaPackages
-commit_change "melpa-packages" "recipes-archive-melpa.json"
 
-download_change "nongnu/nongnu-generated.nix"
-nix-instantiate --show-trace ../../../../../ -A emacs.pkgs.nongnuPackages
+commit_change "elpa-packages" "elpa-generated.nix"
+commit_change "melpa-packages" "recipes-archive-melpa.json"
 commit_change "nongnu-packages" "nongnu-generated.nix"
