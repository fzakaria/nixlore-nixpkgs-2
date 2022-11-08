From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] manual-packages.nix: cosmetical refactor
Date: Tue, 08 Nov 2022 10:59:25 +0000
Message-ID: <200190.patch.97e51ef8d3fe@nixpkgs.nixlore.dev>
In-Reply-To: <200190@nixpkgs.nixlore.dev>
References: <200190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200190/commits/97e51ef8d3fed0618ea10c3e94a2459d1ca68c7a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  | 91 ++++++++++---------
 1 file changed, 46 insertions(+), 45 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 2920fdb057b5..0a6f581411e5 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -1,4 +1,6 @@
-{ lib, pkgs }: self: with self; with lib.licenses; {
+{ lib, pkgs }:
+
+self: with self; {
 
   elisp-ffi = let
     rev = "da37c516a0e59bdce63fb2dc006a231dee62a1d9";
@@ -38,7 +40,7 @@
         driving a subprocess to do the heavy lifting, passing result
         values on to Emacs.
       '';
-      license = publicDomain;
+      license = lib.licenses.publicDomain;
     };
   };
 
@@ -60,7 +62,7 @@
 
     meta = {
       description = "An extension of haskell-mode that provides completion of symbols and documentation browsing";
-      license = bsd3;
+      license = lib.licenses.bsd3;
     };
   };
 
@@ -143,32 +145,51 @@
 
     meta = {
       description = "A chat client and API wrapper for Matrix.org";
-      license = gpl3Plus;
+      license = lib.licenses.gpl3Plus;
     };
 
   };
 
-  agda2-mode = callPackage ./agda2-mode { };
+  prisma-mode = let
+    rev = "5283ca7403bcb21ca0cac8ecb063600752dfd9d4";
+  in melpaBuild {
+    pname = "prisma-mode";
+    version = "20211207.0";
 
-  agda-input = callPackage ./agda-input{ };
+    commit = rev;
 
-  bqn-mode = callPackage ./bqn-mode { };
+    packageRequires = [ js2-mode ];
 
-  llvm-mode = callPackage ./llvm-mode { };
+    src = pkgs.fetchFromGitHub {
+      owner = "pimeys";
+      repo = "emacs-prisma-mode";
+      inherit rev;
+      sha256 = "sha256-DJJfjbu27Gi7Nzsa1cdi8nIQowKH8ZxgQBwfXLB0Q/I=";
+    };
 
-  ott-mode = callPackage ./ott-mode { };
+    recipe = pkgs.writeText "recipe" ''
+      (prisma-mode
+      :repo "pimeys/emacs-prisma-mode"
+      :fetcher github)
+    '';
 
-  urweb-mode = callPackage ./urweb-mode { };
+    meta = {
+      description = "Major mode for Prisma Schema Language";
+      license = lib.licenses.gpl2Only;
+    };
+  };
 
-  voicemacs = callPackage ./voicemacs { };
+  agda-input = callPackage ./agda-input { };
 
-  # Packages made the classical callPackage way
+  agda2-mode = callPackage ./agda2-mode { };
 
-  ebuild-mode = callPackage ./ebuild-mode { };
+  bqn-mode = callPackage ./bqn-mode { };
 
-  evil-markdown = callPackage ./evil-markdown { };
   cask = callPackage ./cask { };
 
+  control-lock = callPackage ./control-lock { };
+
+  ebuild-mode = callPackage ./ebuild-mode { };
 
   emacspeak = callPackage ./emacspeak { };
 
@@ -176,6 +197,8 @@
 
   ess-R-object-popup = callPackage ./ess-R-object-popup { };
 
+  evil-markdown = callPackage ./evil-markdown { };
+
   font-lock-plus = callPackage ./font-lock-plus { };
 
   git-undo = callPackage ./git-undo { };
@@ -192,52 +215,30 @@
 
   jam-mode = callPackage ./jam-mode { };
 
+  llvm-mode = callPackage ./llvm-mode { };
+
   nano-theme = callPackage ./nano-theme { };
 
-  perl-completion = callPackage ./perl-completion { };
+  ott-mode = callPackage ./ott-mode { };
 
-  control-lock = callPackage ./control-lock { };
+  perl-completion = callPackage ./perl-completion { };
 
   pod-mode = callPackage ./pod-mode { };
 
   power-mode = callPackage ./power-mode { };
 
-  prisma-mode = let
-    rev = "5283ca7403bcb21ca0cac8ecb063600752dfd9d4";
-  in melpaBuild {
-    pname = "prisma-mode";
-    version = "20211207.0";
-
-    commit = rev;
-
-    packageRequires = [ js2-mode ];
-
-    src = pkgs.fetchFromGitHub {
-      owner = "pimeys";
-      repo = "emacs-prisma-mode";
-      inherit rev;
-      sha256 = "sha256-DJJfjbu27Gi7Nzsa1cdi8nIQowKH8ZxgQBwfXLB0Q/I=";
-    };
-
-    recipe = pkgs.writeText "recipe" ''
-      (prisma-mode
-      :repo "pimeys/emacs-prisma-mode"
-      :fetcher github)
-    '';
-
-    meta = {
-      description = "Major mode for Prisma Schema Language";
-      license = gpl2Only;
-    };
-  };
-
   structured-haskell-mode = self.shm;
 
   sv-kalender = callPackage ./sv-kalender { };
 
   tree-sitter-langs = callPackage ./tree-sitter-langs { final = self; };
+
   tsc = callPackage ./tsc { };
 
+  urweb-mode = callPackage ./urweb-mode { };
+
+  voicemacs = callPackage ./voicemacs { };
+
   yes-no = callPackage ./yes-no { };
 
   youtube-dl = callPackage ./youtube-dl { };
