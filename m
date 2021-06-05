From: "Tim Cuthbertson" <tim@gfxmonk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] vim-utils: append customRC after plug / pathogen plugins are loaded
Date: Sat, 05 Jun 2021 13:21:33 +0000
Message-ID: <125795.patch.3b4cace64dc1@nixpkgs.nixlore.dev>
In-Reply-To: <125795@nixpkgs.nixlore.dev>
References: <125795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125795/commits/3b4cace64dc19096e6696cfc474fc47b7189e73b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/vim-utils.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 52bf4341fa5b..1163f5dd9f0e 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -341,10 +341,10 @@ let
         beforePlugins
         vamImpl
         (nativeImpl packages)
-        customRC
       ]
       ++ lib.optional (pathogen != null) pathogenImpl
-      ++ lib.optional (plug != null) plugImpl;
+      ++ lib.optional (plug != null) plugImpl
+      ++ [ customRC ];
 
     in
       lib.concatStringsSep "\n" (lib.filter (x: x != null && x != "") entries);
