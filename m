From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mathematica: 13.1.0 -> 13.2.0
Date: Sun, 25 Dec 2022 14:58:48 +0000
Message-ID: <207697.patch.ca595aca5b53@nixpkgs.nixlore.dev>
In-Reply-To: <207697@nixpkgs.nixlore.dev>
References: <207697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207697/commits/ca595aca5b53e747540b0090d0082a3cae804428
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/default.nix      | 11 +++++++---
 .../science/math/mathematica/versions.nix     | 21 +++++++++++++++++--
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index a3f6a83efab1..d7b999018fdf 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -4,6 +4,7 @@
 , cudaPackages
 , cudaSupport ? config.cudaSupport or false
 , lang ? "en"
+, webdoc ? false
 , version ? null
 }:
 
@@ -12,16 +13,20 @@ let versions = callPackage ./versions.nix { };
     matching-versions =
       lib.sort (v1: v2: lib.versionAtLeast v1.version v2.version) (lib.filter
         (v: v.lang == lang
-            && (if version == null then true else isMatching v.version version))
+            && (version == null || isMatching v.version version)
+            && webdoc == v.webdoc)
         versions);
 
     found-version =
       if matching-versions == []
       then throw ("No registered Mathematica version found to match"
-                  + " version=${version} and language=${lang}")
+                  + " version=${version} and language=${lang},"
+                  + " ${if webdoc
+                        then "using web documentation"
+                        else "and with documentation"}")
       else lib.head matching-versions;
 
-    specific-drv = ./. + "/(lib.versions.major found-version.version).nix";
+    specific-drv = ./. + "/${lib.versions.major found-version.version}.nix";
 
     real-drv = if lib.pathExists specific-drv
                then specific-drv
diff --git a/pkgs/applications/science/math/mathematica/versions.nix b/pkgs/applications/science/math/mathematica/versions.nix
index 225ceb6e3b2d..34e2eff86aa6 100644
--- a/pkgs/applications/science/math/mathematica/versions.nix
+++ b/pkgs/applications/science/math/mathematica/versions.nix
@@ -1,6 +1,22 @@
 { lib, requireFile }:
 
 let versions = [
+  {
+    version = "13.2.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-T9XOXA6jpgN6bcO/do9sw1L73ABtyxuZCLzftv4Cl6o=";
+    installer = "Mathematica_13.2.0_LINUX.sh";
+    webdoc = true;
+  }
+  {
+    version = "13.2.0";
+    lang = "en";
+    language = "English";
+    sha256 = "sha256-YRUvl2H9SwpwDZx04ugd7ZnK5G+t88bzAObXsGGVhk0=";
+    installer = "Mathematica_13.2.0_BNDL_LINUX.sh";
+    webdoc = false;
+  }
   {
     version = "13.1.0";
     lang = "en";
@@ -96,8 +112,9 @@ let versions = [
 
 in
 
-lib.flip map versions ({ version, lang, language, sha256, installer }: {
-  inherit version lang;
+lib.flip map versions ({ version, lang, language, sha256, installer
+                       , webdoc ? false }: {
+  inherit version lang webdoc;
   src = requireFile {
     name = installer;
     message = ''
