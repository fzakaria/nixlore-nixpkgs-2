From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] luaPackages.gitsigns-nvim: remove noop override
Date: Sat, 24 Sep 2022 08:18:47 +0000
Message-ID: <192733.patch.9f1566d96553@nixpkgs.nixlore.dev>
In-Reply-To: <192733@nixpkgs.nixlore.dev>
References: <192733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192733/commits/9f1566d96553fe2f45eb0413a2463971c5d71f45
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toVimPlugin` function mentioned is added with #178180.
---
 pkgs/development/lua-modules/overrides.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 1ff2101b1462..74ffea964395 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -514,12 +514,6 @@ with prev;
     '';
   });
 
-  # TODO just while testing, remove afterwards
-  # toVimPlugin should do it instead
-  gitsigns-nvim = prev.gitsigns-nvim.overrideAttrs (oa: {
-    nativeBuildInputs = oa.nativeBuildInputs or [ ] ++ [ vimUtils.vimGenDocHook ];
-  });
-
   # aliases
   cjson = prev.lua-cjson;
 }
