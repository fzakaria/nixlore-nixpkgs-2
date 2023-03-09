From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/customization.nix: makeScope: add pseudo-type and example
Date: Thu, 09 Mar 2023 06:01:37 +0000
Message-ID: <220279.patch.aed43f8f7a40@nixpkgs.nixlore.dev>
In-Reply-To: <220279@nixpkgs.nixlore.dev>
References: <220279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220279/commits/aed43f8f7a40d55cff3bbff5583f4bc6bb71253a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find any good examples of creating a totally fresh scope
(one that doesn't somehow extend some instance of nixpkgs) and had
to puzzle this out on my own.  An example of that, and
pseudo-"types" expected by makeScope, would have helped.  So let's
add those.
---
 lib/customisation.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index cb3a4b561151..664a53a92939 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -270,7 +270,22 @@ rec {
      called with the overridden packages. The package sets may be
      hierarchical: the packages in the set are called with the scope
      provided by `newScope` and the set provides a `newScope` attribute
-     which can form the parent scope for later package sets. */
+     which can form the parent scope for later package sets.
+
+     Type: CallPackageFunction ->                           # newScope
+           (CallPackageFunction -> CallPackageFunction) ->  # f
+           PackageSet                                       # result
+       where
+         CallPackageFunction = PackageDef -> PackageArgs -> Derivation
+         PackageDef = File | Derivation | (PackageArgs -> Derivation)
+         PackageSet = AttrSet of Derivation
+
+     Example of how to create a completely fresh scope:
+
+     lib.makeScope lib.callPackageWith (self: {
+       hello = self.callPackage <nixpkgs/pkgs/applications/misc/hello> { };
+     })
+  */
   makeScope = newScope: f:
     let self = f self // {
           newScope = scope: newScope (self // scope);
