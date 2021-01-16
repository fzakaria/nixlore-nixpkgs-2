From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lualdap: init at 1.2.5
Date: Sat, 16 Jan 2021 01:47:46 +0000
Message-ID: <109486.patch.131bcfcd2997@nixpkgs.nixlore.dev>
In-Reply-To: <109486@nixpkgs.nixlore.dev>
References: <109486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109486/commits/131bcfcd29976e0d673531df7bbf5c436344ee6a
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../lua-modules/generated-packages.nix        | 17 +++++++++++++++
 pkgs/development/lua-modules/overrides.nix    | 21 +++++++++++++++++++
 3 files changed, 39 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index fb90e62769f8..0c00d6ee25cd 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -56,6 +56,7 @@ luaevent,,,,,
 luaexpat,,,1.3.0-1,,arobyn flosse
 luaffi,,http://luarocks.org/dev,,,
 luafilesystem,,,1.7.0-2,,flosse
+lualdap,,,,,
 lualogging,,,,,
 luaossl,,,,lua5_1,
 luaposix,,,,,vyp lblasc
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index fddb028b80ae..dcc11dc3ff3f 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1064,6 +1064,23 @@ luafilesystem = buildLuarocksPackage {
     license.fullName = "MIT/X11";
   };
 };
+lualdap = buildLuarocksPackage {
+  pname = "lualdap";
+  version = "1.2.4.rc1-0";
+
+  src = fetchurl {
+    url    = "mirror://luarocks/lualdap-1.2.4.rc1-0.src.rock";
+    sha256 = "1a46nvkzhsayczj7dxxd7hmacm0wz3dg1vmyh0m0f5k5dz8dlvci";
+  };
+  disabled = (luaOlder "5.1");
+  propagatedBuildInputs = [ lua ];
+
+  meta = with lib; {
+    homepage = "https://github.com/bdellegrazie/lualdap";
+    description = "Simple interface from Lua to an LDAP Client";
+    license.fullName = "MIT";
+  };
+};
 lualogging = buildLuarocksPackage {
   pname = "lualogging";
   version = "1.3.0-1";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 8e77c1902471..34852922669c 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -222,6 +222,27 @@ with super;
     disabled = luaOlder "5.1" || luaAtLeast "5.4" || isLuaJIT;
   });
 
+  lualdap = super.lualdap.override rec {
+    inherit (super.lualdap) pname;
+    version = "1.2.5";
+    # the repo from luarocks is archived, this was updated recently
+    src = pkgs.fetchFromGitHub {
+      owner = pname;
+      repo = pname;
+      rev = "v${version}";
+      sha256 = "0ynjkf636k6xnk65pv8b2l24dk498ccsa1wzak53rji8pwc2q29c";
+    };
+    knownRockspec = "lualdap-${version}-1.rockspec";
+    preConfigure = ''
+      sed -e 's_dev_${version}_g' rockspecs/lualdap/lualdap-${version}.rockspec > lualdap-${version}-1.rockspec
+    '';
+
+    externalDeps = [
+      { name = "LBER"; dep = pkgs.openldap; }
+      { name = "LDAP"; dep = pkgs.openldap; }
+    ];
+  };
+
   luaossl = super.luaossl.override({
     externalDeps = [
       { name = "CRYPTO"; dep = pkgs.openssl; }
