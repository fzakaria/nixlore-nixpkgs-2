From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] luaPackages.std-prototype: init at 2.1-1
Date: Sun, 13 Dec 2026 21:26:25 +0000
Message-ID: <602051.patch.d9a213680dac@nixpkgs.nixlore.dev>
In-Reply-To: <602051@nixpkgs.nixlore.dev>
References: <602051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602051/commits/d9a213680dac0bd710116cbff308eccd37cd7862
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../lua-modules/generated-packages.nix        | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 3889e66ec69e..38da592084d6 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -170,6 +170,7 @@ sqlite,,,,,,
 std._debug,,,,,,
 std.functional,,,,,,
 std.normalize,,,,,,
+std.prototype,,,,,,
 stdlib,,,,41.2.2,,
 teal-language-server,,,,,,
 telescope-manix,,,,,,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 8c29aa91f89f..8ead7773cc51 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6310,6 +6310,48 @@ final: prev: {
     }
   ) { };
 
+  std-prototype = callPackage (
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
+      pname = "std.prototype";
+      version = "2.1-1";
+      knownRockspec =
+        (fetchurl {
+          url = "mirror://luarocks/std.prototype-2.1-1.rockspec";
+          sha256 = "16c5s3md3ddch747q18msy0gpx9plbsnsrs2ppjp271mw2diq494";
+        }).outPath;
+      src = fetchzip {
+        url = "https://github.com/lua-stdlib/prototype/archive/v2.1.zip";
+        sha256 = "16sisa5w05k6fij9zy9mhqiimvnh7d6jk0kdij26l746h5g43462";
+      };
+
+      disabled = luaOlder "5.1" || luaAtLeast "5.6";
+      nativeBuildInputs = [ luarocks-build-luke ];
+      propagatedBuildInputs = [ std-normalize ];
+
+      meta = {
+        homepage = "https://lua-stdlib.github.io/prototype";
+        license = lib.licenses.AND [
+          lib.licenses.mit
+          lib.licenses.x11
+        ];
+        description = "Prototype Oriented Programming with Lua";
+        longDescription = ''
+          A straight forward prototype-based object system, and a selection of
+               useful objects build on it.
+        '';
+      };
+    }
+  ) { };
+
   stdlib = callPackage (
     {
       buildLuarocksPackage,
