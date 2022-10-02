From: "mangoiv" <mail@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fix buildVimPlugin to use pname instead of name
Date: Sun, 02 Oct 2022 13:27:00 +0000
Message-ID: <194065.patch.8cd1a7fab594@nixpkgs.nixlore.dev>
In-Reply-To: <194065@nixpkgs.nixlore.dev>
References: <194065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194065/commits/8cd1a7fab5941a6406b15586fcf888670d90ef5b
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/vim.section.md                    | 2 +-
 pkgs/applications/editors/vim/plugins/build-vim-plugin.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index 087e593086f0..382f436d453f 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -126,7 +126,7 @@ If one of your favourite plugins isn't packaged, you can package it yourself:
 
 let
   easygrep = pkgs.vimUtils.buildVimPlugin {
-    name = "vim-easygrep";
+    pname = "vim-easygrep";
     src = pkgs.fetchFromGitHub {
       owner = "dkprice";
       repo = "vim-easygrep";
diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
index 9e7bb1be2d5c..5984c4e849b3 100644
--- a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
@@ -9,7 +9,8 @@
 
 rec {
   buildVimPlugin = attrs@{
-    name ? "${attrs.pname}-${attrs.version}",
+    pname,
+    version ? "«version-missing»",
     namePrefix ? "vimplugin-",
     src,
     unpackPhase ? "",
@@ -22,8 +23,7 @@ rec {
     ...
   }:
     let drv = stdenv.mkDerivation (attrs // {
-      name = namePrefix + name;
-
+      name = "${namePrefix}${pname}-${version}";
       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
 
       installPhase = ''
