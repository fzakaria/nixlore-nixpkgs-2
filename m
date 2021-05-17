From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: restore aliases
Date: Mon, 17 May 2021 19:42:07 +0000
Message-ID: <123402.patch.fe3cf1d45b78@nixpkgs.nixlore.dev>
In-Reply-To: <123402@nixpkgs.nixlore.dev>
References: <123402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123402/commits/fe3cf1d45b7836ae390ba8a13058905bffd08f61
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 00637f6fb00d..cbc6ec7380ba 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -25,7 +25,7 @@ let
     inherit llvmPackages;
   };
 
-  aliases = if (config.allowAliases or true) then final: prev: {} else (import ./aliases.nix lib);
+  aliases = if (config.allowAliases or true) then (import ./aliases.nix lib) else final: prev: {};
 
   extensible-self = lib.makeExtensible
     (extends aliases
