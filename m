From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimUtils.buildVimPlugin: hard error if called without pname+version
Date: Sun, 02 Oct 2022 13:45:05 +0000
Message-ID: <194069.patch.8b2a34e0b697@nixpkgs.nixlore.dev>
In-Reply-To: <194069@nixpkgs.nixlore.dev>
References: <194069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194069/commits/8b2a34e0b697b4196f7a550cb3ca2e1a561f1e40
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #193323 this is required otherwise building the wrapper for vim/neovim fails with a very hard to debug error.
---
 pkgs/applications/editors/vim/plugins/build-vim-plugin.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
index 9e7bb1be2d5c..a4386d065caf 100644
--- a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
@@ -9,7 +9,8 @@
 
 rec {
   buildVimPlugin = attrs@{
-    name ? "${attrs.pname}-${attrs.version}",
+    pname,
+    version,
     namePrefix ? "vimplugin-",
     src,
     unpackPhase ? "",
@@ -22,7 +23,8 @@ rec {
     ...
   }:
     let drv = stdenv.mkDerivation (attrs // {
-      name = namePrefix + name;
+      pname = namePrefix + pname;
+      inherit version;
 
       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
 
