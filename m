From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstdcxx: building from current version of gcc
Date: Fri, 04 Nov 2022 20:40:17 +0000
Message-ID: <199559.patch.c377b8b59e2d@nixpkgs.nixlore.dev>
In-Reply-To: <199559@nixpkgs.nixlore.dev>
References: <199559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199559/commits/c377b8b59e2de0ee8cef63525709d3458abc150e
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gcc/libstdc++/default.nix       | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/gcc/libstdc++/default.nix

diff --git a/pkgs/development/libraries/gcc/libstdc++/default.nix b/pkgs/development/libraries/gcc/libstdc++/default.nix
new file mode 100644
index 000000000000..790c8bd7f099
--- /dev/null
+++ b/pkgs/development/libraries/gcc/libstdc++/default.nix
@@ -0,0 +1,19 @@
+{gcc, stdenv}:
+
+stdenv.mkDerivation rec {
+
+  pname = "libstdc++";
+  inherit (gcc.cc) src version;
+
+  postUnpack = ''
+    mkdir -p ./build
+    buildRoot=$(readlink -e "./build")
+  '';
+
+  preConfigure = ''
+    sourceRoot=$(readlink -e "./libstdc++-v3")
+    cd $buildRoot
+    configureScript=$sourceRoot/configure
+  '';
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e391e772558c..75e0ad1ac309 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16706,7 +16706,7 @@ with pkgs;
       then targetPackages.stdenv.cc.cc
     else gcc.cc;
 
-  libstdcxx5 = callPackage ../development/libraries/gcc/libstdc++/5.nix { };
+  libstdcxx = callPackage ../development/libraries/gcc/libstdc++ { };
 
   libsigrok = callPackage ../development/tools/libsigrok {
     python = python3;
