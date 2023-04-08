From: "Kasper Kondzielski" <kghost0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noice-nvim: Remove nvim-notify from noice-nvim dependencies
Date: Sat, 08 Apr 2023 18:19:04 +0000
Message-ID: <225319.patch.fc3aa57b3b93@nixpkgs.nixlore.dev>
In-Reply-To: <225319@nixpkgs.nixlore.dev>
References: <225319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225319/commits/fc3aa57b3b932365c30f9f6a1568262eba460bf4
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*!This will change behavior for the end user of noice as they will have to add notify plugin manually!*

Notify plugin is no longer a hard dependency for noice plugin and there is no need to ship noice with it.

In addition to that some plugins will perform auto discovery of plugins that are on the runtime path and in case they find notify they might want to use it.
There is no easy way to remove nvim-notify from the runtime path without doing an override.

https://github.com/folke/noice.nvim#%EF%B8%8F-requirements
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e15d497a80ad..c7a4b2fc96ec 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -706,7 +706,7 @@ self: super: {
   });
 
   noice-nvim = super.noice-nvim.overrideAttrs(old: {
-    dependencies = with self; [ nui-nvim nvim-notify ];
+    dependencies = with self; [ nui-nvim ];
   });
 
   null-ls-nvim = super.null-ls-nvim.overrideAttrs (old: {
