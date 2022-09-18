From: "Florian Warzecha" <liketechnik@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/neovim: fix remote plugin manifest generation
Date: Sun, 18 Sep 2022 21:00:46 +0000
Message-ID: <191852.patch.c0af3359e2a7@nixpkgs.nixlore.dev>
In-Reply-To: <191852@nixpkgs.nixlore.dev>
References: <191852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191852/commits/c0af3359e2a79c0883e82bae6d72147da066ddeb
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stops using ex mode when running neovim for remote plugin manifest
generation, since that leads to errors in more recent neovim versions
with various plugins.

closes #189804
---
 pkgs/applications/editors/neovim/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index d0df6b7356ed..4f204fd7dbcc 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -100,7 +100,7 @@ let
         if ! $out/bin/nvim-wrapper \
           -u ${writeText "manifest.vim" manifestRc} \
           -i NONE -n \
-          -E -V1rplugins.log -s \
+          -V1rplugins.log \
           +UpdateRemotePlugins +quit! > outfile 2>&1; then
           cat outfile
           echo -e "\nGenerating rplugin.vim failed!"
