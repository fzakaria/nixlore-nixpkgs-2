From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] emacsPackages.rec-mode: remove manual package
Date: Sat, 16 Oct 2021 01:52:02 +0000
Message-ID: <141832.patch.d5a4a819f84f@nixpkgs.nixlore.dev>
In-Reply-To: <141832@nixpkgs.nixlore.dev>
References: <141832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141832/commits/d5a4a819f84f913ef762c8f580e0c089f7a0caf7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it is provided by GNU ELPA.
---
 .../emacs/elisp-packages/manual-packages.nix   |  2 --
 .../emacs/elisp-packages/rec-mode/default.nix  | 18 ------------------
 2 files changed, 20 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/rec-mode/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 2ee92e251bf0..3f5dd795ccb9 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -198,8 +198,6 @@
 
   railgun = callPackage ./railgun { };
 
-  rec-mode = callPackage ./rec-mode { };
-
   structured-haskell-mode = self.shm;
 
   sv-kalender = callPackage ./sv-kalender { };
diff --git a/pkgs/applications/editors/emacs/elisp-packages/rec-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/rec-mode/default.nix
deleted file mode 100644
index 8cb560fde534..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/rec-mode/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ lib
-, trivialBuild
-, recutils
-}:
-
-trivialBuild {
-  pname = "rec-mode";
-
-  inherit (recutils) version src;
-
-  postUnpack = ''
-    sourceRoot="$sourceRoot/etc"
-  '';
-
-  meta = recutils.meta // {
-    description = "A major mode for editing rec files";
-  };
-}
