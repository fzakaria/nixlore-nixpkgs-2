From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins: wrap with lib.makeScope newScope
Date: Thu, 29 Jun 2023 17:21:25 +0000
Message-ID: <240566.patch.9ddc591f11c3@nixpkgs.nixlore.dev>
In-Reply-To: <240566@nixpkgs.nixlore.dev>
References: <240566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240566/commits/9ddc591f11c37a5768044643a256129cfe6210fa
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index be2653b3782e..f8f66b93beb8 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , pkgs
 , stdenv
+, newScope
 }:
 
 let
@@ -47,7 +48,7 @@ let
       '';
     }));
 
-in rec {
+in lib.makeScope newScope (self: with self; {
   inherit mkTmuxPlugin;
 
   mkDerivation = throw "tmuxPlugins.mkDerivation is deprecated, use tmuxPlugins.mkTmuxPlugin instead"; # added 2021-03-14
@@ -644,9 +645,7 @@ in rec {
     };
   };
 
-  tmux-thumbs = pkgs.callPackage ./tmux-thumbs {
-    inherit mkTmuxPlugin;
-  };
+  tmux-thumbs = self.callPackage ./tmux-thumbs { };
 
   urlview = mkTmuxPlugin {
     pluginName = "urlview";
@@ -722,4 +721,4 @@ in rec {
       sha256 = "hRvkBf+YrWycecnDixAsD4CAHg3KsioomfJ/nLl5Zgs=";
     };
   };
-}
+})
