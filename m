From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.lua-resty-jwt: use builtin submodule
Date: Sun, 01 Mar 2026 03:54:15 +0000
Message-ID: <495416.patch.89657fcdf2b8@nixpkgs.nixlore.dev>
In-Reply-To: <495416@nixpkgs.nixlore.dev>
References: <495416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495416/commits/89657fcdf2b850c0590a0acf8b06e6a87a5c746a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer need override, updater will respect it.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 maintainers/scripts/luarocks-packages.csv           | 2 +-
 pkgs/development/lua-modules/generated-packages.nix | 3 ++-
 pkgs/development/lua-modules/overrides.nix          | 7 -------
 3 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 24343c0f7e03..be367af4df5c 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -67,7 +67,7 @@ lua-lsp,,,,,,
 lua-messagepack,,,,,,
 lua-protobuf,,,,,,lockejan
 lua-resty-http,,,,,,
-lua-resty-jwt,,,,,,
+lua-resty-jwt,,,,,,,true
 lua-resty-openidc,,,,,,
 lua-resty-openssl,,,,,,
 lua-resty-session,,,,,,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 3905b0e2ee64..b2a6f69a2967 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2515,7 +2515,8 @@ final: prev: {
         owner = "cdbattags";
         repo = "lua-resty-jwt";
         tag = "v0.4.0";
-        hash = "sha256-f0Ma6svW3bsi7S87GW+VDJlxjnBRCcEUGqL0ArlyI2c=";
+        hash = "sha256-71Y88ZvmvysgTmY19eogLO1xNaY0WMjhZ//r18dFPdw=";
+        fetchSubmodules = true;
       };
 
       disabled = luaOlder "5.1";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index f4b07b833b95..d3c8b853495d 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -552,13 +552,6 @@ in
     ];
   });
 
-  lua-resty-jwt = prev.lua-resty-jwt.overrideAttrs (old: {
-    src = old.src.override {
-      fetchSubmodules = true;
-      hash = "sha256-71Y88ZvmvysgTmY19eogLO1xNaY0WMjhZ//r18dFPdw=";
-    };
-  });
-
   lua-resty-openidc = prev.lua-resty-openidc.overrideAttrs (old: {
     postConfigure = (old.postConfigure or "") + ''
       substituteInPlace "$rockspecFilename" \
