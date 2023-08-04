From: "Gytis Ivaskevicius" <me@gytis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "lib.getExe: Do not make assumptions about the main program"
Date: Fri, 04 Aug 2023 13:48:53 +0000
Message-ID: <247120.patch.158a41c54871@nixpkgs.nixlore.dev>
In-Reply-To: <247120@nixpkgs.nixlore.dev>
References: <247120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247120/commits/158a41c548719d26cd42905c5290f8a7abd65662
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e6e16bc11843045aa95dbe1194f9bf0cbb083e0e.
---
 lib/meta.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index d32a37fe61d7..5fd55c4e90d6 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -144,9 +144,5 @@ rec {
        => "/nix/store/am9ml4f4ywvivxnkiaqwr0hyxka1xjsf-mustache-go-1.3.0/bin/mustache"
   */
   getExe = x:
-    "${lib.getBin x}/bin/${x.meta.mainProgram or (
-      # This could be turned into an error when 23.05 is at end of life
-      lib.warn "getExe: Package ${lib.strings.escapeNixIdentifier x.meta.name or x.pname or x.name} does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, specify the full path to the program, such as \"\${lib.getBin foo}/bin/bar\"."
-      lib.getName x
-    )}";
+    "${lib.getBin x}/bin/${x.meta.mainProgram or (lib.getName x)}";
 }
