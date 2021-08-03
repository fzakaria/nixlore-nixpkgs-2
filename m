From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.telescope-fzf-native-nvim: enable build phase
Date: Tue, 03 Aug 2021 12:36:36 +0000
Message-ID: <132548.patch.5113141cb1ca@nixpkgs.nixlore.dev>
In-Reply-To: <132548@nixpkgs.nixlore.dev>
References: <132548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132548/commits/5113141cb1ca1ac981de3766f91fc0fcd4cca1ee
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 0ae30ec468b9..d540d94b830f 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -497,7 +497,10 @@ self: super: {
 
   telescope-fzf-native-nvim = super.telescope-fzf-native-nvim.overrideAttrs (old: {
     dependencies = with self; [ telescope-nvim ];
+
+    dontBuild = false;
     buildPhase = "make";
+
     meta.platforms = lib.platforms.all;
   });
 
