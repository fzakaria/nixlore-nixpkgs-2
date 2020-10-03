From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages: group all buildWithGit packages together
Date: Sat, 03 Oct 2020 15:29:25 +0000
Message-ID: <99485.patch.1f9b5eaa5e8a@nixpkgs.nixlore.dev>
In-Reply-To: <99485@nixpkgs.nixlore.dev>
References: <99485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99485/commits/1f9b5eaa5e8adafef48d87d6f81e044189283455
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/melpa-packages.nix    | 76 +++++++++----------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 7124f848545a..200f471ac9fe 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -125,16 +125,10 @@ let
           packageRequires = with self; [ evil ];
         });
 
-        evil-magit = buildWithGit super.evil-magit;
-
-        eopengrok = buildWithGit super.eopengrok;
-
         ess-R-data-view = super.ess-R-data-view.override {
           inherit (self.melpaPackages) ess ctable popup;
         };
 
-        forge = buildWithGit super.forge;
-
         flycheck-rtags = fix-rtags super.flycheck-rtags;
 
         pdf-tools = super.pdf-tools.overrideAttrs (old: {
@@ -205,6 +199,12 @@ let
           '';
         });
 
+        evil-magit = buildWithGit super.evil-magit;
+
+        eopengrok = buildWithGit super.eopengrok;
+
+        forge = buildWithGit super.forge;
+
         magit = buildWithGit super.magit;
 
         magit-find-file = buildWithGit super.magit-find-file;
@@ -241,6 +241,38 @@ let
 
         kubernetes-evil = buildWithGit super.kubernetes-evil;
 
+        egg = buildWithGit super.egg;
+
+        kapacitor = buildWithGit super.kapacitor;
+
+        gerrit = buildWithGit super.gerrit;
+
+        gerrit-download = buildWithGit super.gerrit-download;
+
+        github-pullrequest = buildWithGit super.github-pullrequest;
+
+        jist = buildWithGit super.jist;
+
+        mandoku = buildWithGit super.mandoku;
+
+        mandoku-tls = buildWithGit super.mandoku-tls;
+
+        magit-p4 = buildWithGit super.magit-p4;
+
+        magit-rbr = buildWithGit super.magit-rbr;
+
+        magit-diff-flycheck = buildWithGit super.magit-diff-flycheck;
+
+        magit-reviewboard = buildWithGit super.magit-reviewboard;
+
+        magit-patch-changelog = buildWithGit super.magit-patch-changelog;
+
+        magit-circleci = buildWithGit super.magit-circleci;
+
+        orgit = buildWithGit super.orgit;
+
+        orgit-forge = buildWithGit super.orgit-forge;
+
         # upstream issue: missing file header
         mhc = super.mhc.override {
           inherit (self.melpaPackages) calfw;
@@ -384,45 +416,13 @@ let
           propagatedUserEnvPkgs = [ external.editorconfig-core-c ];
         });
 
-        egg = buildWithGit super.egg;
-
         # missing dependencies
         evil-search-highlight-persist = super.evil-search-highlight-persist.overrideAttrs (attrs: {
           packageRequires = with self; [ evil highlight ];
         });
 
-        kapacitor = buildWithGit super.kapacitor;
-
-        gerrit = buildWithGit super.gerrit;
-
-        gerrit-download = buildWithGit super.gerrit-download;
-
-        github-pullrequest = buildWithGit super.github-pullrequest;
-
         helm-rtags = fix-rtags super.helm-rtags;
 
-        jist = buildWithGit super.jist;
-
-        mandoku = buildWithGit super.mandoku;
-
-        mandoku-tls = buildWithGit super.mandoku-tls;
-
-        magit-p4 = buildWithGit super.magit-p4;
-
-        magit-rbr = buildWithGit super.magit-rbr;
-
-        magit-diff-flycheck = buildWithGit super.magit-diff-flycheck;
-
-        magit-reviewboard = buildWithGit super.magit-reviewboard;
-
-        magit-patch-changelog = buildWithGit super.magit-patch-changelog;
-
-        magit-circleci = buildWithGit super.magit-circleci;
-
-        orgit = buildWithGit super.orgit;
-
-        orgit-forge = buildWithGit super.orgit-forge;
-
         # tries to write to $HOME
         php-auto-yasnippets = super.php-auto-yasnippets.overrideAttrs (attrs: {
           HOME = "/tmp";
