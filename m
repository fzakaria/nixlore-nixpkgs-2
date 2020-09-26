From: "Hugo Lageneste" <hugo.lageneste@visium.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.vimsence: init at 2020-06-30
Date: Sat, 26 Sep 2020 16:37:05 +0000
Message-ID: <98874.patch.5f9f43cf02db@nixpkgs.nixlore.dev>
In-Reply-To: <98874@nixpkgs.nixlore.dev>
References: <98874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98874/commits/5f9f43cf02db8736b739cd4f9d884a4385580f41
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix    | 8 ++++++++
 pkgs/misc/vim-plugins/vim-plugin-names | 1 +
 2 files changed, 9 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 18515293655b..3874a85c191a 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -228,6 +228,14 @@ self: super: {
     configurePhase = "cd plugins/nvim";
   });
 
+  vimsence = super.vimsence.overrideAttrs(old: {
+    meta = with stdenv.lib; {
+      description = "Discord rich presence for Vim";
+      homepage = "https://github.com/hugolgst/vimsence";
+      maintainers = with stdenv.lib.maintainers; [ hugolgst ];
+    };
+  });
+
   vim-gist = super.vim-gist.overrideAttrs(old: {
     dependencies = with super; [ webapi-vim ];
   });
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index f328d0505fa1..5ed015253b48 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -150,6 +150,7 @@ hrsh7th/vim-vsnip
 hrsh7th/vim-vsnip-integ
 hsanson/vim-android
 hsitz/VimOrganizer
+hugolgst/vimsence
 iamcco/coc-spell-checker
 iamcco/coc-vimlsp
 ianks/vim-tsx
