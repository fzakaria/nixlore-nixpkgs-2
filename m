From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] lua-modules: use composeManyExtensions
Date: Mon, 22 Aug 2022 23:32:35 +0000
Message-ID: <187934.patch.613c4107502b@nixpkgs.nixlore.dev>
In-Reply-To: <187934@nixpkgs.nixlore.dev>
References: <187934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187934/commits/613c4107502b9d9906584dec11487947bcc70c53
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/lua-modules/default.nix b/pkgs/development/lua-modules/default.nix
index 0c8bc1814b53..8f1ca7deea16 100644
--- a/pkgs/development/lua-modules/default.nix
+++ b/pkgs/development/lua-modules/default.nix
@@ -17,13 +17,13 @@ let
   generatedPackages = if (builtins.pathExists ./generated-packages.nix) then
     (final: prev: pkgs.callPackage ./generated-packages.nix { inherit (final) callPackage; } final prev) else (final: prev: {});
 
-  extensible-self = lib.makeExtensible
-    (extends overrides
-        (extends overridenPackages
-          (extends generatedPackages
-              initialPackages
-              )
-          )
-    );
+  extensions = lib.composeManyExtensions [
+    generatedPackages
+    overridenPackages
+    overrides
+  ];
+
+  extensible-self = lib.makeExtensible (lib.extends extensions initialPackages);
+
 in
   extensible-self
