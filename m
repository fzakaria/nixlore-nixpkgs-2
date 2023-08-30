From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.ebuild-mode: switch to melpaBuild
Date: Wed, 30 Aug 2023 12:59:10 +0000
Message-ID: <252340.patch.a1244e36f9e4@nixpkgs.nixlore.dev>
In-Reply-To: <252340@nixpkgs.nixlore.dev>
References: <252340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252340/commits/a1244e36f9e4300431130a2c5e83d2e3a6c747ba
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Advantages:
- info manual is built and installed
- conform to package.el
  without any config, open a foo.ebuild file and its major-mode is set
  to ebuild-mode.
---
 .../manual-packages/ebuild-mode/default.nix          | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
index d06ba3d8a6214..510f4bac15c88 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
@@ -1,6 +1,6 @@
-{ lib, trivialBuild, fetchurl }:
+{ lib, melpaBuild, fetchurl, writeText }:
 
-trivialBuild rec {
+melpaBuild rec {
   pname = "ebuild-mode";
   version = "1.65";
 
@@ -9,6 +9,14 @@ trivialBuild rec {
     sha256 = "sha256-vJ+UlPMIuZ02da9R67wIq2dVaWElu/sYmWx2KgBQ9B8=";
   };
 
+  commit = "not-used-but-has-to-be-set";
+
+  recipe = writeText "recipe" ''
+    (ebuild-mode
+      :url "https://anongit.gentoo.org/git/proj/ebuild-mode.git"
+      :fetcher git)
+  '';
+
   meta = with lib; {
     description = "Major modes for Gentoo package files";
     license = licenses.gpl2Plus;
