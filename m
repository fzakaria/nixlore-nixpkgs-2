From: "Benjamin Orthen" <benjamin.orthen@aisec.fraunhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.perl-completion: fix evaluation and mark as broken
Date: Wed, 18 Jan 2023 23:18:14 +0000
Message-ID: <211476.patch.210c48b466ba@nixpkgs.nixlore.dev>
In-Reply-To: <211476@nixpkgs.nixlore.dev>
References: <211476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211476/commits/210c48b466ba60d2be685c9d6a767d5e6e27f2d9
X-GitHub-Login: benotn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    perl-completion (https://www.emacswiki.org/emacs/perl-completion.el)
    depends on anything.el which is not in emacsPackages and has not
    seen any updates since 2017
---
 .../manual-packages/perl-completion/default.nix        | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/perl-completion/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/perl-completion/default.nix
index ad12c606abb9..178fb16751e2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/perl-completion/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/perl-completion/default.nix
@@ -1,19 +1,17 @@
-{ lib
-, trivial-build
+{ trivialBuild
 , fetchurl
 }:
 
-trivial-build {
-  name = "perl-completion";
+trivialBuild {
+  pname = "perl-completion";
 
   src = fetchurl {
     url = "http://emacswiki.org/emacs/download/perl-completion.el";
     sha256 = "0x6qsgs4hm87k0z9q3g4p6508kc3y123j5jayll3jf3lcl2vm6ks";
   };
 
-  dontUnpack = true;
-
   meta = {
+    broken = true;
     description = "Minor mode provides useful features for editing perl codes";
     homepage = "http://emacswiki.org/emacs/PerlCompletion";
   };
