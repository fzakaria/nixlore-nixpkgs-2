From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: merge equal packages using `outPath` attribute
Date: Sat, 25 Mar 2023 12:03:29 +0000
Message-ID: <223064.patch.e034caee1edf@nixpkgs.nixlore.dev>
In-Reply-To: <223064@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064/commits/e034caee1edfc0dbd364360726a69b778183ab59
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 666e6502d161..de288a7fba95 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -466,7 +466,11 @@ rec {
       descriptionClass = "noun";
       check = x: isDerivation x || isStorePath x;
       merge = loc: defs:
-        let res = mergeOneOption loc defs;
+        # See https://github.com/NixOS/nixpkgs/issues/222753 for design details.
+        # Reconcile packages using `outPath` equality
+        # `meta` attribute is ignored as it is not supposed
+        # to have any role in the actual contents of the derivation.
+        let res = mergeEqualOption loc (map (def: def.outPath) defs);
         in if builtins.isPath res || (builtins.isString res && ! builtins.hasContext res)
           then toDerivation res
           else res;
