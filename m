From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] top-level: Add deprecation warning to aliases
Date: Tue, 12 Sep 2023 13:07:17 +0000
Message-ID: <254752.patch.89dea83de832@nixpkgs.nixlore.dev>
In-Reply-To: <254752@nixpkgs.nixlore.dev>
References: <254752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254752/commits/89dea83de832f18762192c9edad9857815c68ccf
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 95041195aaa1..fdd97f782e6b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -40,11 +40,21 @@ let
     then throw "Alias ${n} is still in all-packages.nix"
     else alias;
 
+  deprecationWarning = n: v:
+    if !(with builtins; tryEval (typeOf v)).success then
+      v  # Presumably a `throw`
+    else
+      let trailer =
+        with lib; optionalString (isDerivation v)
+          ", use `${v.pname}` instead";
+      in lib.warn "`pkgs.${n}` is deprecated${trailer}" v;
+
   mapAliases = aliases:
     lib.mapAttrs (n: alias:
-      removeDistribute
-        (removeRecurseForDerivations
-          (checkInPkgs n alias)))
+      deprecationWarning n
+        (removeDistribute
+          (removeRecurseForDerivations
+            (checkInPkgs n alias))))
       aliases;
 in
 
