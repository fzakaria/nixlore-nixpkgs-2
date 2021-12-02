From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.makeOverridable: Inject nonOverriddenArgs
Date: Thu, 02 Dec 2021 23:07:01 +0000
Message-ID: <148355.patch.885f95ffa73b@nixpkgs.nixlore.dev>
In-Reply-To: <148355@nixpkgs.nixlore.dev>
References: <148355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148355/commits/885f95ffa73bfe5f503f11f55c1122ffb0df54d6
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for retrieving the configurable parameters of a
package.
---
 lib/customisation.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 234a528527d3..57973f9f1227 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -77,6 +77,9 @@ rec {
       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
       # Change the result of the function call by applying g to it
       overrideResult = g: makeOverridable (copyArgs (args: g (f args))) origArgs;
+
+      # List of arguments not supplied by origArgs
+      nonOverriddenArgs = builtins.filter (arg: !builtins.hasAttr arg origArgs) (builtins.attrNames (lib.functionArgs f));
     in
       if builtins.isAttrs result then
         result // {
@@ -84,11 +87,15 @@ rec {
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
           ${if result ? overrideAttrs then "overrideAttrs" else null} = fdrv:
             overrideResult (x: x.overrideAttrs fdrv);
+
+          inherit nonOverriddenArgs;
         }
       else if lib.isFunction result then
         # Transform the result into a functor while propagating its arguments
         lib.setFunctionArgs result (lib.functionArgs result) // {
           override = overrideArgs;
+
+          inherit nonOverriddenArgs;
         }
       else result;
 
