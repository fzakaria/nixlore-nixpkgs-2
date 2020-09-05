From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: Inherit meta from node plugins
Date: Sat, 05 Sep 2020 22:24:13 +0000
Message-ID: <97267.patch.f885a3a70b94@nixpkgs.nixlore.dev>
In-Reply-To: <97267@nixpkgs.nixlore.dev>
References: <97267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97267/commits/f885a3a70b94dbf41f35e896def2e714ca478a18
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 525fb34cefbe..18515293655b 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -633,7 +633,7 @@ self: super: {
     ];
     nodePackage2VimPackage = name: buildVimPluginFrom2Nix {
       pname = name;
-      inherit (nodePackages.${name}) version;
+      inherit (nodePackages.${name}) version meta;
       src = "${nodePackages.${name}}/lib/node_modules/${name}";
     };
   in
