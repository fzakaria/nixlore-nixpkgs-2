From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] emacs.pkgs.melpaStablepackages.gl-conf-mode: Mark broken
Date: Thu, 13 Jan 2022 11:20:52 +0000
Message-ID: <154878.patch.49d99e503403@nixpkgs.nixlore.dev>
In-Reply-To: <154878@nixpkgs.nixlore.dev>
References: <154878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154878/commits/49d99e5034034a044a4f7e360435fd32aa62380a
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix         | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index d4bdfc35622f..9155665be02c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -114,6 +114,12 @@ let
           then markBroken super.fold-dwim
           else super.fold-dwim;
 
+        # upstream issue: missing file header
+        gl-conf-mode =
+          if super.gl-conf-mode.version == "0.3"
+          then markBroken super.gl-conf-mode
+          else super.gl-conf-mode;
+
         # upstream issue: missing file header
         link = markBroken super.link;
 
