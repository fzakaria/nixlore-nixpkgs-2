From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] emacs.pkgs.sunrise-commander: refactor
Date: Wed, 14 Jun 2023 03:23:09 +0000
Message-ID: <237676.patch.dbda8e5dd2e1@nixpkgs.nixlore.dev>
In-Reply-To: <237676@nixpkgs.nixlore.dev>
References: <237676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237676/commits/dbda8e5dd2e12a6dae9bccb19fb06390b23f5585
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b7ee29f38c252b212cb9e9abf600f6e2c1f23fa)
---
 .../sunrise-commander/default.nix                | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
index eaa7d8b57793..035f17d6415a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
@@ -4,13 +4,13 @@
 , emacs
 }:
 
-trivialBuild rec {
+trivialBuild {
   pname = "sunrise-commander";
-  version = "0.pre+unstable=2021-09-27";
+  version = "unstable=2021-09-27";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "sunrise-commander";
+    repo = "sunrise-commander";
     rev = "16e6df7e86c7a383fb4400fae94af32baf9cb24e";
     hash = "sha256-D36qiRi5OTZrBtJ/bD/javAWizZ8NLlC/YP4rdLCSsw=";
   };
@@ -19,11 +19,11 @@ trivialBuild rec {
     emacs
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/sunrise-commander/sunrise-commander/";
     description = "Orthodox (two-pane) file manager for Emacs";
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.AndersonTorres ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.AndersonTorres ];
+    platforms = lib.platforms.all;
   };
 }
