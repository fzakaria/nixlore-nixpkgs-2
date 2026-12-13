From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hunspell: add bashNonInteractive and perl for script shebangs
Date: Sun, 13 Dec 2026 20:20:13 +0000
Message-ID: <601996.patch.c3c2473ef704@nixpkgs.nixlore.dev>
In-Reply-To: <601996@nixpkgs.nixlore.dev>
References: <601996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601996/commits/c3c2473ef7048e1b5a6e7888bddaee5cd8052beb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/hu/hunspell/package.nix b/pkgs/by-name/hu/hunspell/package.nix
index 547ab84ac1b6..ba999e49390a 100644
--- a/pkgs/by-name/hu/hunspell/package.nix
+++ b/pkgs/by-name/hu/hunspell/package.nix
@@ -2,10 +2,12 @@
   lib,
   stdenv,
   autoreconfHook,
+  bashNonInteractive,
   callPackage,
   fetchFromGitHub,
   ncurses,
   nix-update-script,
+  perl,
   readline,
   testers,
   validatePkgConfig,
@@ -41,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    # Shebangs of bin/affixcompress, bin/makealias, bin/wordforms and
+    # bin/wordlist2hunspell
+    bashNonInteractive
+    perl # Shebang of bin/ispellaff2myspell
     ncurses
     readline
   ];
