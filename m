From: "Milo Gertjejansen" <milo@milogert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] beekeeper-studio: 3.6.2 -> 3.9.9 and ultimate edition
Date: Thu, 11 May 2023 16:09:28 +0000
Message-ID: <231313.patch.3aaaa740f1eb@nixpkgs.nixlore.dev>
In-Reply-To: <231313@nixpkgs.nixlore.dev>
References: <231313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231313/commits/3aaaa740f1eb1a5e841417a949854ce7e565eeaa
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../database/beekeeper-studio/common.nix      | 38 ++++++++++++++++
 .../beekeeper-studio/community-edition.nix    | 16 +++++++
 .../database/beekeeper-studio/default.nix     | 43 ++-----------------
 .../beekeeper-studio/ultimate-edition.nix     | 16 +++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 5 files changed, 77 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/development/tools/database/beekeeper-studio/common.nix
 create mode 100644 pkgs/development/tools/database/beekeeper-studio/community-edition.nix
 create mode 100644 pkgs/development/tools/database/beekeeper-studio/ultimate-edition.nix

diff --git a/pkgs/development/tools/database/beekeeper-studio/common.nix b/pkgs/development/tools/database/beekeeper-studio/common.nix
new file mode 100644
index 000000000000..a44471531f58
--- /dev/null
+++ b/pkgs/development/tools/database/beekeeper-studio/common.nix
@@ -0,0 +1,38 @@
+{ lib, fetchurl, appimageTools, version, url, sha512, pname }:
+
+let
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    inherit sha512 url;
+    name = "${pname}-${version}.AppImage";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit name src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit name src;
+
+  multiPkgs = null; # no 32bit needed
+  extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
+
+  extraInstallCommands = ''
+    ln -s $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+    install -m 444 -D ${appimageContents}/${pname}.png \
+      $out/share/icons/hicolor/512x512/apps/${pname}.png
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = with lib; {
+    description = "Modern and easy to use SQL client for MySQL, Postgres, SQLite, SQL Server, and more. Linux, MacOS, and Windows";
+    homepage = "https://www.beekeeperstudio.io";
+    changelog = "https://github.com/beekeeper-studio/beekeeper-studio/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ milogert alexnortung ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/database/beekeeper-studio/community-edition.nix b/pkgs/development/tools/database/beekeeper-studio/community-edition.nix
new file mode 100644
index 000000000000..6d566895001b
--- /dev/null
+++ b/pkgs/development/tools/database/beekeeper-studio/community-edition.nix
@@ -0,0 +1,16 @@
+{ callPackage, stdenv }:
+
+let
+  is_arm = stdenv.hostPlatform.isAarch64;
+  arm_postfix = if is_arm then "-arm64" else "";
+
+  pname = "beekeeper-studio";
+  version = "3.9.9";
+
+  sha512 =
+    if is_arm then "3hw829csgv2r2yydfazlf74s6cnwi7zaifkgpllyjd762k5xk7h73xfl33aagldn4gbwp1cqfx80f0kglz194mgggr85rylfg9xhv8x"
+              else "22vxrczdqrklj0q3wlxcws4afnwpcp9cn1fpdl6flwlcsrgvk9n522g3852zg6f52wycf65bq434kb78dk3yc85578zdylm42jhdhr7"
+  ;
+
+  url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${version}/Beekeeper-Studio-${version}${arm_postfix}.AppImage";
+in callPackage ./common.nix { inherit url sha512 pname version; }
diff --git a/pkgs/development/tools/database/beekeeper-studio/default.nix b/pkgs/development/tools/database/beekeeper-studio/default.nix
index 12e5a656d1aa..d97568448a23 100644
--- a/pkgs/development/tools/database/beekeeper-studio/default.nix
+++ b/pkgs/development/tools/database/beekeeper-studio/default.nix
@@ -1,41 +1,6 @@
-{ lib, fetchurl, appimageTools, pkgs }:
+{ callPackage, ultimate, ... }:
 
 let
-  pname = "beekeeper-studio";
-  version = "3.6.2";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${version}/Beekeeper-Studio-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
-    sha512 = "sha512-an4Gqx2mx/rnkLe/LUAz3qRdrqWBcrWcdCiNi8Hz1OKBp1SWN3acU8RppIM0uwlrcBkjnigbbM5DZ2o+svA23A==";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit name src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit name src;
-
-  multiPkgs = null; # no 32bit needed
-  extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
-
-  extraInstallCommands = ''
-    ln -s $out/bin/${name} $out/bin/${pname}
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/${pname}.png \
-      $out/share/icons/hicolor/512x512/apps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
-  meta = with lib; {
-    description = "Modern and easy to use SQL client for MySQL, Postgres, SQLite, SQL Server, and more. Linux, MacOS, and Windows";
-    homepage = "https://www.beekeeperstudio.io";
-    changelog = "https://github.com/beekeeper-studio/beekeeper-studio/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ milogert alexnortung ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
+  builder = if ultimate then ./ultimate-edition.nix
+                        else ./community-edition.nix;
+in callPackage builder {}
diff --git a/pkgs/development/tools/database/beekeeper-studio/ultimate-edition.nix b/pkgs/development/tools/database/beekeeper-studio/ultimate-edition.nix
new file mode 100644
index 000000000000..0a2410012354
--- /dev/null
+++ b/pkgs/development/tools/database/beekeeper-studio/ultimate-edition.nix
@@ -0,0 +1,16 @@
+{ callPackage, stdenv, ... }:
+
+let
+  is_arm = stdenv.hostPlatform.isAarch64;
+  arm_postfix = if is_arm then "-arm64" else "";
+
+  pname = "beekeeper-studio";
+  version = "3.9.9";
+
+  sha512 =
+    if is_arm then "2pmigd5lnd38qympfq6lb7myzng446icqwbccf5152xy39ysbjm0gzrngw3w2p043ixd817v88w49ppcrmiwvxpgal4avpbsivhdbs0"
+              else "16lzrhl6xfz803namg0linaayv27gmf31rpw30pg5q1w6pq5xkcbn0i6vmfzl4bnn3qpjri0adbvc34xa8i456di63mzn470yxy40rk"
+  ;
+
+  url = "https://github.com/beekeeper-studio/ultimate-releases/releases/download/v${version}/Beekeeper-Studio-Ultimate-${version}${arm_postfix}.AppImage";
+in callPackage ./common.nix { inherit url sha512 pname version; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3fed8944d36..05ea61ca5399 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14488,7 +14488,9 @@ with pkgs;
     openjdk = openjdk11_headless;
   };
 
-  beekeeper-studio = callPackage ../development/tools/database/beekeeper-studio { };
+  beekeeper-studio = callPackage ../development/tools/database/beekeeper-studio { ultimate = false; };
+
+  beekeeper-studio-ultimate = callPackage ../development/tools/database/beekeeper-studio { ultimate = true; };
 
   bigloo = callPackage ../development/compilers/bigloo { };
 
