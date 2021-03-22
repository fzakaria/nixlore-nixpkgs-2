From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix
Date: Mon, 22 Mar 2021 21:40:51 +0000
Message-ID: <117285.patch.2509e18580b7@nixpkgs.nixlore.dev>
In-Reply-To: <117285@nixpkgs.nixlore.dev>
References: <117285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117285/commits/2509e18580b728a58214941676c5b0bda6a45d75
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 955af42d56df..a7e59710d90d 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -402,7 +402,7 @@ self: super: {
       export HOME=$TMPDIR
       echo $HOME
       set -x
-      ${neovim}/bin/nvim -n -u NONE -i NONE -V1 -E --cmd "set rtp+=$out/share/vim-plugins/minimap-vim" --cmd "set loadplugins" -c "MinimapToggle"  +quit!
+      ${neovim}/bin/nvim -n -u NONE -i NONE -V1 --cmd "set rtp+=$out/share/vim-plugins/minimap-vim" --cmd "runtime! plugin/*.vim" -c "MinimapToggle"  +quit!
     '';
   });
 
