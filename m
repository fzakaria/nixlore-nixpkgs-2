From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fish: Fix foreign-env function path
Date: Sun, 24 Jan 2021 13:08:01 +0000
Message-ID: <110689.patch.6230ff7dd8ef@nixpkgs.nixlore.dev>
In-Reply-To: <110689@nixpkgs.nixlore.dev>
References: <110689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110689/commits/6230ff7dd8ef1b2489befbd30493cc77c3e40420
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index d3f7d3eb1af5..392f06eb9332 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -24,7 +24,7 @@ let
     "source /etc/fish/${file}.fish"
   else
     ''
-      set fish_function_path ${pkgs.fishPlugins.foreign-env}/share/fish-foreign-env/functions $fish_function_path
+      set fish_function_path ${pkgs.fishPlugins.foreign-env}/share/fish/vendor_functions.d $fish_function_path
       fenv source /etc/fish/foreign-env/${file} > /dev/null
       set -e fish_function_path[1]
     '';
