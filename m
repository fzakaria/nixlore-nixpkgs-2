From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-full: Take failing evaluation of plugins into account when constructing closure
Date: Mon, 09 Aug 2021 21:43:57 +0000
Message-ID: <133297.patch.93f08a8c1990@nixpkgs.nixlore.dev>
In-Reply-To: <133297@nixpkgs.nixlore.dev>
References: <133297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133297/commits/93f08a8c1990e1669e749f3744a992e9a8317096
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/132755 broke the evaluation of terraform-full by adding a throw to one of the providers.
---
 pkgs/applications/networking/cluster/terraform/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 9bc10753a852..410540c5de48 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -114,7 +114,7 @@ let
           passthru = {
             withPlugins = newplugins:
               withPlugins (x: newplugins x ++ actualPlugins);
-            full = withPlugins lib.attrValues;
+            full = withPlugins (plugins: lib.filter (x: (builtins.tryEval x).success) (lib.attrValues plugins));
 
             # Ouch
             overrideDerivation = f:
