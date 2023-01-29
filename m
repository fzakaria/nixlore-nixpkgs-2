From: "Krzysztof Kotlenga" <k.kotlenga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.gruvbox-nvim: Remove unused lush dependency
Date: Sun, 29 Jan 2023 20:28:49 +0000
Message-ID: <213440.patch.d234d85007ff@nixpkgs.nixlore.dev>
In-Reply-To: <213440@nixpkgs.nixlore.dev>
References: <213440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213440/commits/d234d85007ffadd020eb6aa702fdeff09570233e
X-GitHub-Login: pocek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gruvbox-nvim doesn't depend on lush since
https://github.com/ellisonleao/gruvbox.nvim/commit/de05c0ff9647afa14a892b2d107d1ad915dbf4c5
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 3086cbf82414..5cdf4b1d658a 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -484,10 +484,6 @@ self: super: {
     dependencies = with self; [ plenary-nvim ];
   });
 
-  gruvbox-nvim = super.gruvbox-nvim.overrideAttrs (old: {
-    dependencies = with self; [ lush-nvim ];
-  });
-
   himalaya-vim = super.himalaya-vim.overrideAttrs (old: {
     postPatch = ''
       substituteInPlace plugin/himalaya.vim \
