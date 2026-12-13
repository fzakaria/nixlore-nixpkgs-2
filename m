From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] luaPackages.optparse: init at 3-1
Date: Sun, 13 Dec 2026 21:26:23 +0000
Message-ID: <602051.patch.ffdb3bbb47d7@nixpkgs.nixlore.dev>
In-Reply-To: <602051@nixpkgs.nixlore.dev>
References: <602051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602051/commits/ffdb3bbb47d7f639e71d222df71c67fab4398f77
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../lua-modules/generated-packages.nix        | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index a6d91c2a715f..149bda85e139 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -147,6 +147,7 @@ nvim-cmp,https://raw.githubusercontent.com/hrsh7th/nvim-cmp/main/nvim-cmp-scm-1.
 nvim-nio,,,,,5.1,mrcjkb
 nvim-web-devicons,,,,,5.1,
 oil.nvim,,,,,5.1,
+optparse,,,,,,
 orgmode,,,,,5.1,
 papis.nvim,,,,,5.1,GaetanLepage
 pathlib.nvim,,,,,5.1,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 3905b0e2ee64..ab4c6068f708 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -5413,6 +5413,46 @@ final: prev: {
     }
   ) { };
 
+  optparse = callPackage (
+    {
+      buildLuarocksPackage,
+      fetchurl,
+      fetchzip,
+      luaAtLeast,
+      luaOlder,
+      luarocks-build-luke,
+    }:
+    buildLuarocksPackage {
+      pname = "optparse";
+      version = "3-1";
+      knownRockspec =
+        (fetchurl {
+          url = "mirror://luarocks/optparse-3-1.rockspec";
+          sha256 = "1fnhbklp7mmxnj4c851qcbbyf9j5jxng407ybf10hap0cjn46r7r";
+        }).outPath;
+      src = fetchzip {
+        url = "https://github.com/gvvaughan/optparse/archive/v3.zip";
+        sha256 = "0ndkwfc5la516b6wgrdxvwhjjmv14zgq4i1qry47iqg5y0dbcgx9";
+      };
+
+      disabled = luaOlder "5.1" || luaAtLeast "5.6";
+      nativeBuildInputs = [ luarocks-build-luke ];
+
+      meta = {
+        homepage = "https://gvvaughan.github.io/optparse";
+        license = lib.licenses.AND [
+          lib.licenses.mit
+          lib.licenses.x11
+        ];
+        description = "Parse and process command-line options";
+        longDescription = ''
+          Automatically generate a custom command-line option parser from
+                just the long-form help text for your program.
+        '';
+      };
+    }
+  ) { };
+
   orgmode = callPackage (
     {
       buildLuarocksPackage,
