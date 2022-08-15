From: "Janne Pulkkinen" <janne.pulkkinen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-isort: fix build
Date: Mon, 15 Aug 2022 16:37:56 +0000
Message-ID: <186815.patch.16f934eb47c3@nixpkgs.nixlore.dev>
In-Reply-To: <186815@nixpkgs.nixlore.dev>
References: <186815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186815/commits/16f934eb47c3957653272546dd7ca9e5fbc74c62
X-GitHub-Login: Matoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isort dropped Python 2 support in 5.0.0.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index b2477665ec90..fad8c091f906 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1101,7 +1101,7 @@ self: super: {
   vim-isort = super.vim-isort.overrideAttrs (old: {
     postPatch = ''
       substituteInPlace ftplugin/python_vimisort.vim \
-        --replace 'import vim' 'import vim; import sys; sys.path.append("${python2.pkgs.isort}/${python2.sitePackages}")'
+        --replace 'import vim' 'import vim; import sys; sys.path.append("${python3.pkgs.isort}/${python3.sitePackages}")'
     '';
   });
 
