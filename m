From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vimPlugins.nvim-teal-maker: use pathDependencies
Date: Tue, 27 Dec 2022 21:55:38 +0000
Message-ID: <208029.patch.b76a1489b658@nixpkgs.nixlore.dev>
In-Reply-To: <208029@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029/commits/b76a1489b65871389bfaf6459188af179d2d167e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 08b8ae20412e..0101eb3c1d2f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -674,10 +674,7 @@ self: super: {
   });
 
   nvim-teal-maker = super.nvim-teal-maker.overrideAttrs (old: {
-    postPatch = ''
-      substituteInPlace lua/tealmaker/init.lua \
-        --replace cyan ${luaPackages.cyan}/bin/cyan
-    '';
+    passthru.pathDependencies = [ luaPackages.cyan ];
     vimCommandCheck = "TealBuild";
   });
 
