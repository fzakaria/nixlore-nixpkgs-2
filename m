From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: lua-unbound
Date: Fri, 18 Mar 2022 07:42:21 +0000
Message-ID: <164571.c1072106451@nixpkgs.nixlore.dev>
In-Reply-To: <164571@nixpkgs.nixlore.dev>
References: <164571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164571#issuecomment-1072106451
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit doesn't work for me.
With this change:
```diff
diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index d69546cdf07..a2ffc24c3ad 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -64,6 +64,7 @@ luasocket,,,,,,
 luasql-sqlite3,,,,,,vyp
 luassert,,,,,,
 luasystem,,,,,,
+luaunbound,,,,,
 luautf8,,,,,,pstn
 luazip,,,,,,
 lua-yajl,,,,,,pstn
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 71d85a776bb..bffb8a4de20 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1944,6 +1944,31 @@ buildLuarocksPackage {
   };
 }) {};

+luaunbound = callPackage({ buildLuarocksPackage, luaOlder, luaAtLeast
+, fetchurl, lua
+}:
+buildLuarocksPackage {
+  pname = "luaunbound";
+  version = "1.0.0-1";
+  knownRockspec = (fetchurl {
+    url    = "https://luarocks.org/manifests/zash/luaunbound-1.0.0-1.rockspec";
+    sha256 = "sha256-dt+LIJBmnzgg2KcXHOf4QwzQO/psDA3tSbfIzNuKk/4=";
+  }).outPath;
+  src = fetchurl {
+    url    = "https://code.zash.se/dl/luaunbound/luaunbound-1.0.0.tar.gz";
+    sha256 = "sha256-beRapkwhzw7LzLc0t8HtqIc6YTW74UL781P3cqkHUNM=";
+  };
+
+  disabled = (luaOlder "5.1") || (luaAtLeast "5.5");
+  propagatedBuildInputs = [ lua ];
+
+  meta = with lib; {
+    homepage = "https://www.zash.se/luaunbound.html";
+    description = "A binding to libunbound";
+    license.fullName = "MIT";
+  };
+}) {};
+
 luautf8 = callPackage({ buildLuarocksPackage, luaOlder, luaAtLeast
 , fetchurl, lua
 }:
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 9190f1fff86..8dbf11dc9a9 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -257,6 +257,12 @@ with prev;
     ];
   });

+  luaunbound = prev.lib.overrideLuarocks prev.luaunbound (drv: {
+    buildInputs = [
+      pkgs.unbound
+    ];
+  });
+
   luuid = (prev.lib.overrideLuarocks prev.luuid (drv: {
     externalDeps = [
       { name = "LIBUUID"; dep = pkgs.libuuid; }
```
Error build:
```
error: builder for '/nix/store/d8y05597wc1vah6ahdx22mm0prdacz54-lua5.2-luaunbound-1.0.0-1.drv' failed with exit code 1;
       last 10 log lines:
       >
       > Error: Could not find library file for libunbound
       >   No file libunbound.a in /nix/store/98d5pm4rwjvahyqcirhl0972c9l5nhj1-unbound-1.14.0/lib
       >   No file libunbound.a in /nix/store/98d5pm4rwjvahyqcirhl0972c9l5nhj1-unbound-1.14.0/lib64
       >   No file libunbound.so in /nix/store/98d5pm4rwjvahyqcirhl0972c9l5nhj1-unbound-1.14.0/lib
       >   No file libunbound.so in /nix/store/98d5pm4rwjvahyqcirhl0972c9l5nhj1-unbound-1.14.0/lib64
       >   No file matching libunbound.so.* in /nix/store/98d5pm4rwjvahyqcirhl0972c9l5nhj1-unbound-1.14.0/lib
       >   No file matching libunbound.so.* in /nix/store/98d5pm4rwjvahyqcirhl0972c9l5nhj1-unbound-1.14.0/lib64
       > You may have to install libunbound in your system and/or pass libunbound_DIR or libunbound_LIBDIR to the luarocks command.
       > Example: luarocks install luaunbound libunbound_DIR=/usr/local

```
