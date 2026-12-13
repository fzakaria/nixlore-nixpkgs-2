From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] luaPackages.std-functional: init at 2.1-1
Date: Sun, 13 Dec 2026 21:26:24 +0000
Message-ID: <602051.patch.6bc67914535d@nixpkgs.nixlore.dev>
In-Reply-To: <602051@nixpkgs.nixlore.dev>
References: <602051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602051/commits/6bc67914535d89b64a60ba4756d75a868ae89021
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../lua-modules/generated-packages.nix        | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 149bda85e139..3889e66ec69e 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -168,6 +168,7 @@ serpent,,,,,,lockejan
 sofa,,,,,,f4z3r
 sqlite,,,,,,
 std._debug,,,,,,
+std.functional,,,,,,
 std.normalize,,,,,,
 stdlib,,,,41.2.2,,
 teal-language-server,,,,,,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index ab4c6068f708..8c29aa91f89f 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6224,6 +6224,48 @@ final: prev: {
     }
   ) { };
 
+  std-functional = callPackage (
+    {
+      buildLuarocksPackage,
+      fetchurl,
+      fetchzip,
+      luaAtLeast,
+      luaOlder,
+      luarocks-build-luke,
+      std-normalize,
+    }:
+    buildLuarocksPackage {
+      pname = "std.functional";
+      version = "2.1-1";
+      knownRockspec =
+        (fetchurl {
+          url = "mirror://luarocks/std.functional-2.1-1.rockspec";
+          sha256 = "08a697lqn1jp4vm4z2pkwxvrh96q83gmsaam4vgrri5vvx7va8a2";
+        }).outPath;
+      src = fetchzip {
+        url = "https://github.com/lua-stdlib/functional/archive/v2.1.zip";
+        sha256 = "1nvmczfwi47wx599mr6nwh44vw6pwz9497f6nmcrdn2s1yhwr4d4";
+      };
+
+      disabled = luaOlder "5.1" || luaAtLeast "5.6";
+      nativeBuildInputs = [ luarocks-build-luke ];
+      propagatedBuildInputs = [ std-normalize ];
+
+      meta = {
+        homepage = "https://lua-stdlib.github.io/functional";
+        license = lib.licenses.AND [
+          lib.licenses.mit
+          lib.licenses.x11
+        ];
+        description = "Functional Programming with Lua";
+        longDescription = ''
+          An immutable tuple object, and many higher-order functions to help
+                program in a functional style using tuples and Lua tables.
+        '';
+      };
+    }
+  ) { };
+
   std-normalize = callPackage (
     {
       buildLuarocksPackage,
