From: "Sibyl" <129029530+yebei199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.coerce-nvim: init at 5.1.1
Date: Mon, 07 Dec 2026 03:34:08 +0000
Message-ID: <598578.patch.287db7574ff2@nixpkgs.nixlore.dev>
In-Reply-To: <598578@nixpkgs.nixlore.dev>
References: <598578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598578/commits/287db7574ff21bee473396a70a8a25e7e8b6b280
X-GitHub-Login: yebei199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gregorias/coerce.nvim

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ce0a7d63b1d4..e30b626347a8 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -3721,6 +3721,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  coerce-nvim = buildVimPlugin {
+    pname = "coerce.nvim";
+    version = "5.1.1";
+    src = fetchFromGitHub {
+      owner = "gregorias";
+      repo = "coerce.nvim";
+      tag = "v5.1.1";
+      hash = "sha256-FcLTf48sk6i1dZjS6kRsUXM8oP43Y1Ch8L83BqYERxE=";
+    };
+    meta.homepage = "https://github.com/gregorias/coerce.nvim/";
+    meta.license = getLicenseFromSpdxId "GPL-3.0-only";
+    meta.hydraPlatforms = [ ];
+  };
+
   cole-nvim = buildVimPlugin {
     pname = "cole.nvim";
     version = "0-unstable-2026-07-14";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 60b7fcbc2e91..b2b44697fa5a 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -942,6 +942,10 @@ assertNoAdditions {
     nvimSkipModules = [ "codesettings.build.cli" ];
   };
 
+  coerce-nvim = super.coerce-nvim.overrideAttrs {
+    dependencies = [ self.coop-nvim ];
+  };
+
   colorful-menu-nvim = super.colorful-menu-nvim.overrideAttrs {
     # Local bug reproduction modules
     nvimSkipModules = [
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 31fa7caa82c8..6dc8e2cc6a24 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -264,6 +264,7 @@ https://github.com/olimorris/codecompanion.nvim/,,
 https://github.com/mrjones2014/codesettings.nvim/,,
 https://github.com/johnseth97/codex.nvim/,,
 https://github.com/metakirby5/codi.vim/,,
+https://github.com/gregorias/coerce.nvim/,,
 https://github.com/thekylehuang/cole.nvim/,,
 https://github.com/archseer/colibri.vim/,,
 https://github.com/tjdevries/colorbuddy.nvim/,,
