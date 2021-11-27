From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boost177: init
Date: Sat, 27 Nov 2021 16:59:12 +0000
Message-ID: <147611.patch.4b0c202e7bac@nixpkgs.nixlore.dev>
In-Reply-To: <147611@nixpkgs.nixlore.dev>
References: <147611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147611/commits/4b0c202e7bacf92c6daffb39ae641f30e54fa9d7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.77.nix      | 15 +++++++++++++++
 pkgs/development/libraries/boost/default.nix   |  1 +
 pkgs/development/tools/boost-build/default.nix |  2 +-
 pkgs/top-level/all-packages.nix                |  1 +
 4 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/boost/1.77.nix

diff --git a/pkgs/development/libraries/boost/1.77.nix b/pkgs/development/libraries/boost/1.77.nix
new file mode 100644
index 000000000000..a4d4c8c34fb8
--- /dev/null
+++ b/pkgs/development/libraries/boost/1.77.nix
@@ -0,0 +1,15 @@
+{ callPackage, fetchurl, fetchpatch, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "1.77.0";
+
+  src = fetchurl {
+    urls = [
+      "mirror://sourceforge/boost/boost_1_77_0.tar.bz2"
+      "https://dl.bintray.com/boostorg/release/1.77.0/source/boost_1_77_0.tar.bz2"
+    ];
+    # SHA256 from http://www.boost.org/users/history/version_1_77_0.html
+    sha256 = "fc9f85fc030e233142908241af7a846e60630aa7388de9a5fafb1f3a26840854";
+  };
+})
+
diff --git a/pkgs/development/libraries/boost/default.nix b/pkgs/development/libraries/boost/default.nix
index 3b79378605f2..aeb0878a0d11 100644
--- a/pkgs/development/libraries/boost/default.nix
+++ b/pkgs/development/libraries/boost/default.nix
@@ -44,4 +44,5 @@ in {
   boost173 = makeBoost ./1.73.nix;
   boost174 = makeBoost ./1.74.nix;
   boost175 = makeBoost ./1.75.nix;
+  boost177 = makeBoost ./1.77.nix;
 }
diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
index c6c66d4d212d..cb806d80688e 100644
--- a/pkgs/development/tools/boost-build/default.nix
+++ b/pkgs/development/tools/boost-build/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     sourceRoot="$sourceRoot/tools/build"
   '';
 
-  patches = [
+  patches = lib.optionals (useBoost?version -> lib.versionOlder useBoost.version "1.77") [
     # Upstream defaults to gcc on darwin, but we use clang.
     ./darwin-default-toolset.patch
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24b91291488a..ba8ee302cf23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15770,6 +15770,7 @@ with pkgs;
     boost173
     boost174
     boost175
+    boost177
   ;
 
   boost15x = boost159;
