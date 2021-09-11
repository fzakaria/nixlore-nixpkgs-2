From: "Timothy DeHerrera" <tim.deh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.generators: fix toGitINI when passed a drv
Date: Sat, 11 Sep 2021 23:37:04 +0000
Message-ID: <137451.patch.47b488287102@nixpkgs.nixlore.dev>
In-Reply-To: <137451@nixpkgs.nixlore.dev>
References: <137451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137451/commits/47b488287102eba926d4ffbb489529e851cd5f21
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index bcb0f371a9b5..1e9fa9b8a6d7 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -169,7 +169,8 @@ rec {
       # converts { a.b.c = 5; } to { "a.b".c = 5; } for toINI
       gitFlattenAttrs = let
         recurse = path: value:
-          if isAttrs value then
+        assert lib.assertMsg (! lib.isDerivation value) "`${lib.getName value}` is a derivation. If you meant to pass its store path, convert it to a string.";
+        if isAttrs value then
             lib.mapAttrsToList (name: value: recurse ([ name ] ++ path) value) value
           else if length path > 1 then {
             ${concatStringsSep "." (lib.reverseList (tail path))}.${head path} = value;
