From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: Fix functionTo description
Date: Tue, 01 Mar 2022 01:05:30 +0000
Message-ID: <162283.patch.fb023114ed4f@nixpkgs.nixlore.dev>
In-Reply-To: <162283@nixpkgs.nixlore.dev>
References: <162283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162283/commits/fb023114ed4f41a1e66acb505e23eccf6eaa5050
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index c47a35cd0d67..e36b874840bf 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -510,7 +510,7 @@ rec {
 
     functionTo = elemType: mkOptionType {
       name = "functionTo";
-      description = "function that evaluates to a(n) ${elemType.name}";
+      description = "function that evaluates to a(n) ${elemType.description}";
       check = isFunction;
       merge = loc: defs:
         fnArgs: (mergeDefinitions (loc ++ [ "[function body]" ]) elemType (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs)).mergedValue;
