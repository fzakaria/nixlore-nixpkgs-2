From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] luaPackages.stdlib: 41.2.2-1 -> 42-1
Date: Sun, 13 Dec 2026 21:26:26 +0000
Message-ID: <602051.patch.809516642265@nixpkgs.nixlore.dev>
In-Reply-To: <602051@nixpkgs.nixlore.dev>
References: <602051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602051/commits/809516642265a7465ff9c61a0ebaa27b054034fe
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the 41.2.2 pin. 42 supports Lua 5.5 and gets the callable environment
fix through std.normalize.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 maintainers/scripts/luarocks-packages.csv     |  2 +-
 .../lua-modules/generated-packages.nix        | 31 ++++++++++++++-----
 pkgs/development/lua-modules/lib.nix          |  2 +-
 3 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 38da592084d6..fb538527035e 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -171,7 +171,7 @@ std._debug,,,,,,
 std.functional,,,,,,
 std.normalize,,,,,,
 std.prototype,,,,,,
-stdlib,,,,41.2.2,,
+stdlib,,,,,,
 teal-language-server,,,,,,
 telescope-manix,,,,,,
 telescope.nvim,,,,,5.1,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 8ead7773cc51..4759cf4888c3 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6359,30 +6359,45 @@ final: prev: {
       fetchzip,
       luaAtLeast,
       luaOlder,
+      optparse,
+      std-_debug,
+      std-functional,
+      std-normalize,
+      std-prototype,
     }:
     buildLuarocksPackage {
       pname = "stdlib";
-      version = "41.2.2-1";
+      version = "42-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/stdlib-41.2.2-1.rockspec";
-          sha256 = "0rscb4cm8s8bb8fk8rknc269y7bjqpslspsaxgs91i8bvabja6f6";
+          url = "mirror://luarocks/stdlib-42-1.rockspec";
+          sha256 = "15sjq294dhxgmfkjvp6xdadbggmx5wh4hfbwn5x9gz976qwj4rr8";
         }).outPath;
       src = fetchzip {
-        url = "http://github.com/lua-stdlib/lua-stdlib/archive/release-v41.2.2.zip";
-        sha256 = "0ry6k0wh4vyar1z68s0qmqzkdkfn9lcznsl8av7x78qz6l16wfw4";
+        url = "https://github.com/lua-stdlib/lua-stdlib/archive/v42.zip";
+        sha256 = "042r8406c6lxpl4jzfmjz3xcy6y5w6hf97sm8kqxjx4a1zwdgdr4";
       };
 
-      disabled = luaOlder "5.1" || luaAtLeast "5.5";
+      disabled = luaOlder "5.1" || luaAtLeast "5.6";
+      propagatedBuildInputs = [
+        optparse
+        std-_debug
+        std-functional
+        std-normalize
+        std-prototype
+      ];
 
       meta = {
-        homepage = "http://lua-stdlib.github.io/lua-stdlib";
+        homepage = "https://lua-stdlib.github.io/lua-stdlib";
         license = lib.licenses.AND [
           lib.licenses.mit
           lib.licenses.x11
         ];
         description = "General Lua Libraries";
-        longDescription = "stdlib is a library of modules for common programming tasks, including list, table and functional operations, objects, pickling, pretty-printing and command-line option parsing.";
+        longDescription = ''
+          stdlib is a library of modules for common programming tasks,
+                including list and table operations, and pretty-printing.
+        '';
       };
     }
   ) { };
diff --git a/pkgs/development/lua-modules/lib.nix b/pkgs/development/lua-modules/lib.nix
index 9f0afbe52c84..1714f6d1d058 100644
--- a/pkgs/development/lua-modules/lib.nix
+++ b/pkgs/development/lua-modules/lib.nix
@@ -66,7 +66,7 @@ rec {
 
     Example:
      getDataFolder luaPackages.stdlib
-     => stdlib-41.2.2-1-rocks/stdlib/41.2.2-1/doc
+     => stdlib-42-1-rocks/stdlib/42-1/doc
   */
   getDataFolder = drv: "${drv.pname}-${drv.version}-rocks/${drv.pname}/${drv.version}";
 
