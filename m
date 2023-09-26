From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] graalvmCEPackages: reorganize each product in its own subdirectory
Date: Tue, 26 Sep 2023 12:31:54 +0000
Message-ID: <257433.patch.3e9ecc840b77@nixpkgs.nixlore.dev>
In-Reply-To: <257433@nixpkgs.nixlore.dev>
References: <257433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257433/commits/3e9ecc840b778c82db5288b2239bac2612ebf1e4
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graalvm/community-edition/default.nix     | 15 ++++----
 .../graalvm/community-edition/graaljs.nix     | 15 --------
 .../community-edition/graaljs/default.nix     | 15 ++++++++
 .../community-edition/graaljs/hashes.nix      | 22 +++++++++++
 .../graalvm/community-edition/graalnodejs.nix | 15 --------
 .../community-edition/graalnodejs/default.nix | 15 ++++++++
 .../community-edition/graalnodejs/hashes.nix  | 22 +++++++++++
 .../graalvm/community-edition/graalpy.nix     | 16 --------
 .../community-edition/graalpy/default.nix     | 16 ++++++++
 .../community-edition/graalpy/hashes.nix      | 22 +++++++++++
 .../community-edition/graalvm-ce/hashes.nix   | 22 +++++++++++
 .../community-edition/hashes-graaljs.nix      | 22 -----------
 .../community-edition/hashes-graalnodejs.nix  | 22 -----------
 .../community-edition/hashes-graalpy.nix      | 22 -----------
 .../community-edition/hashes-graalvm-ce.nix   | 22 -----------
 .../community-edition/hashes-truffleruby.nix  | 22 -----------
 .../graalvm/community-edition/truffleruby.nix | 37 -------------------
 .../community-edition/truffleruby/default.nix | 37 +++++++++++++++++++
 .../community-edition/truffleruby/hashes.nix  | 22 +++++++++++
 .../graalvm/community-edition/update.sh       |  4 +-
 20 files changed, 204 insertions(+), 201 deletions(-)
 delete mode 100644 pkgs/development/compilers/graalvm/community-edition/graaljs.nix
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/graaljs/default.nix
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/graaljs/hashes.nix
 delete mode 100644 pkgs/development/compilers/graalvm/community-edition/graalnodejs.nix
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/graalnodejs/default.nix
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/graalnodejs/hashes.nix
 delete mode 100644 pkgs/development/compilers/graalvm/community-edition/graalpy.nix
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/graalpy/default.nix
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/graalpy/hashes.nix
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/graalvm-ce/hashes.nix
 delete mode 100644 pkgs/development/compilers/graalvm/community-edition/hashes-graaljs.nix
 delete mode 100644 pkgs/development/compilers/graalvm/community-edition/hashes-graalnodejs.nix
 delete mode 100644 pkgs/development/compilers/graalvm/community-edition/hashes-graalpy.nix
 delete mode 100644 pkgs/development/compilers/graalvm/community-edition/hashes-graalvm-ce.nix
 delete mode 100644 pkgs/development/compilers/graalvm/community-edition/hashes-truffleruby.nix
 delete mode 100644 pkgs/development/compilers/graalvm/community-edition/truffleruby.nix
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/truffleruby/default.nix
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/truffleruby/hashes.nix

diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index bae453487679..726db815fe4e 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -20,9 +20,10 @@ let
     "aarch64-darwin" = "macos-aarch64";
     "x86_64-darwin" = "macos-x64";
   };
-  version = product: (import (./. + "/hashes-${product}.nix")).version;
-  source = product: (import (./. + "/hashes-${product}.nix")).${product}.${javaPlatform.${stdenv.system}}
-    or (import (./. + "/hashes-${product}.nix")).${product}.${javaPlatformForProducts.${stdenv.system}}
+  hashes = product: (import (./. + "/${product}/hashes.nix"));
+  version = product: (hashes product).version;
+  source = product: (hashes product).${product}.${javaPlatform.${stdenv.system}}
+    or (hashes product).${product}.${javaPlatformForProducts.${stdenv.system}}
     or (throw "Unsupported product combination: product=${product} system=${stdenv.system}");
 in
 rec {
@@ -34,22 +35,22 @@ rec {
     meta.platforms = builtins.attrNames javaPlatform;
   };
 
-  graaljs = callPackage ./graaljs.nix {
+  graaljs = callPackage ./graaljs {
     version = version "graaljs";
     src = fetchurl (source "graaljs");
   };
 
-  graalnodejs = callPackage ./graalnodejs.nix {
+  graalnodejs = callPackage ./graalnodejs {
     version = "21";
     src = fetchurl (source "graalnodejs");
   };
 
-  graalpy = callPackage ./graalpy.nix {
+  graalpy = callPackage ./graalpy {
     version = version "graalpy";
     src = fetchurl (source "graalpy");
   };
 
-  truffleruby = callPackage ./truffleruby.nix {
+  truffleruby = callPackage ./truffleruby {
     version = version "truffleruby";
     src = fetchurl (source "truffleruby");
   };
diff --git a/pkgs/development/compilers/graalvm/community-edition/graaljs.nix b/pkgs/development/compilers/graalvm/community-edition/graaljs.nix
deleted file mode 100644
index 00aafa51d7c0..000000000000
--- a/pkgs/development/compilers/graalvm/community-edition/graaljs.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ graalvmCEPackages
-, src
-, version
-}:
-
-graalvmCEPackages.buildGraalvmProduct {
-  inherit src version;
-  product = "js-installable-svm";
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    echo "Testing GraalJS"
-    echo '1 + 1' | $out/bin/js
-  '';
-}
diff --git a/pkgs/development/compilers/graalvm/community-edition/graaljs/default.nix b/pkgs/development/compilers/graalvm/community-edition/graaljs/default.nix
new file mode 100644
index 000000000000..00aafa51d7c0
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/graaljs/default.nix
@@ -0,0 +1,15 @@
+{ graalvmCEPackages
+, src
+, version
+}:
+
+graalvmCEPackages.buildGraalvmProduct {
+  inherit src version;
+  product = "js-installable-svm";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    echo "Testing GraalJS"
+    echo '1 + 1' | $out/bin/js
+  '';
+}
diff --git a/pkgs/development/compilers/graalvm/community-edition/graaljs/hashes.nix b/pkgs/development/compilers/graalvm/community-edition/graaljs/hashes.nix
new file mode 100644
index 000000000000..5ecfc4dffdda
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/graaljs/hashes.nix
@@ -0,0 +1,22 @@
+# Generated by pkgs/development/compilers/graalvm/community-edition/update.sh script
+{
+  "version" = "23.1.0";
+  "graaljs" = {
+    "linux-aarch64" = {
+      sha256 = "09q88nsbz0lrl866x3hqxm3hb5wpn4x5rp6pk69x1v6xzl58wzq2";
+      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graaljs-community-23.1.0-linux-aarch64.tar.gz";
+    };
+    "linux-amd64" = {
+      sha256 = "0zlk0gpxwjkh4wxsc310kl80ipgk5si1lmyx0q2hqsw9lm98n41g";
+      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graaljs-community-23.1.0-linux-amd64.tar.gz";
+    };
+    "macos-aarch64" = {
+      sha256 = "0ph3c6jgbvm3cliyqlccd2l292a7p0051l3sv7yf3318r6zrrk7m";
+      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graaljs-community-23.1.0-macos-aarch64.tar.gz";
+    };
+    "macos-amd64" = {
+      sha256 = "1y5mc92yync85ywcahvq8x9jlla0rzjd4g7cm6q7p21wvfwp4d5q";
+      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graaljs-community-23.1.0-macos-amd64.tar.gz";
+    };
+  };
+}
diff --git a/pkgs/development/compilers/graalvm/community-edition/graalnodejs.nix b/pkgs/development/compilers/graalvm/community-edition/graalnodejs.nix
deleted file mode 100644
index cc38253657ce..000000000000
--- a/pkgs/development/compilers/graalvm/community-edition/graalnodejs.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ graalvmCEPackages
-, src
-, version
-}:
-
-graalvmCEPackages.buildGraalvmProduct {
-  inherit src version;
-  product = "nodejs-installable-svm";
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    echo "Testing NodeJS"
-    $out/bin/npx --help
-  '';
-}
diff --git a/pkgs/development/compilers/graalvm/community-edition/graalnodejs/default.nix b/pkgs/development/compilers/graalvm/community-edition/graalnodejs/default.nix
new file mode 100644
index 000000000000..cc38253657ce
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/graalnodejs/default.nix
@@ -0,0 +1,15 @@
+{ graalvmCEPackages
+, src
+, version
+}:
+
+graalvmCEPackages.buildGraalvmProduct {
+  inherit src version;
+  product = "nodejs-installable-svm";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    echo "Testing NodeJS"
+    $out/bin/npx --help
+  '';
+}
diff --git a/pkgs/development/compilers/graalvm/community-edition/graalnodejs/hashes.nix b/pkgs/development/compilers/graalvm/community-edition/graalnodejs/hashes.nix
new file mode 100644
index 000000000000..b9679ae0c3b3
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/graalnodejs/hashes.nix
@@ -0,0 +1,22 @@
+# Generated by pkgs/development/compilers/graalvm/community-edition/update.sh script
+{
+  "version" = "23.1.0";
+  "graalnodejs" = {
+    "linux-aarch64" = {
+      sha256 = "056x616pp0b25wsryzrfrfnjaxr3444fc3hmv8jspl4pjxjrais2";
+      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graalnodejs-community-23.1.0-linux-aarch64.tar.gz";
+    };
+    "linux-amd64" = {
+      sha256 = "1si2ifwihszv06sqd25mswibiqbxhxgj6yw829f8zrdhs0sra2nz";
+      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graalnodejs-community-23.1.0-linux-amd64.tar.gz";
+    };
+    "macos-aarch64" = {
+      sha256 = "1g6pql0pdxhxwpjqyfkaq07dar8sx2wipsyrjc7hmz3z7pjxcf5i";
+      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graalnodejs-community-23.1.0-macos-aarch64.tar.gz";
+    };
+    "macos-amd64" = {
+      sha256 = "1ffkdavrs92h3f5yil15v3i7r9aggkpfqd13gl5ipqlrk6pykhr7";
+      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graalnodejs-community-23.1.0-macos-amd64.tar.gz";
+    };
+  };
+}
diff --git a/pkgs/development/compilers/graalvm/community-edition/graalpy.nix b/pkgs/development/compilers/graalvm/community-edition/graalpy.nix
deleted file mode 100644
index 3526f9fc0b3a..000000000000
--- a/pkgs/development/compilers/graalvm/community-edition/graalpy.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ graalvmCEPackages
-, src
-, version
-}:
-
-graalvmCEPackages.buildGraalvmProduct {
-  inherit src version;
-  product = "graalpy";
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    echo "Testing GraalPy"
-    $out/bin/graalpy -c 'print(1 + 1)'
-    echo '1 + 1' | $out/bin/graalpy
-  '';
-}
diff --git a/pkgs/development/compilers/graalvm/community-edition/graalpy/default.nix b/pkgs/development/compilers/graalvm/community-edition/graalpy/default.nix
new file mode 100644
index 000000000000..3526f9fc0b3a
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/graalpy/default.nix
@@ -0,0 +1,16 @@
+{ graalvmCEPackages
+, src
+, version
+}:
+
+graalvmCEPackages.buildGraalvmProduct {
+  inherit src version;
+  product = "graalpy";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    echo "Testing GraalPy"
+    $out/bin/graalpy -c 'print(1 + 1)'
+    echo '1 + 1' | $out/bin/graalpy
+  '';
+}
diff --git a/pkgs/development/compilers/graalvm/community-edition/graalpy/hashes.nix b/pkgs/development/compilers/graalvm/community-edition/graalpy/hashes.nix
new file mode 100644
index 000000000000..3e543b44569b
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/graalpy/hashes.nix
@@ -0,0 +1,22 @@
+# Generated by pkgs/development/compilers/graalvm/community-edition/update.sh script
+{
+  "version" = "23.1.0";
+  "graalpy" = {
+    "linux-aarch64" = {
+      sha256 = "0n0zz86h7jsqgdiyj6vj7qw57ny40jpmfvylyxq70riy86a4zp67";
+      url = "https://github.com/oracle/graalpython/releases/download/graal-23.1.0/graalpy-community-23.1.0-linux-aarch64.tar.gz";
+    };
+    "linux-amd64" = {
+      sha256 = "0nnv255f2bqc4l88iw48f71874ryjn16bb8qn1yk7daj1pck80vj";
+      url = "https://github.com/oracle/graalpython/releases/download/graal-23.1.0/graalpy-community-23.1.0-linux-amd64.tar.gz";
+    };
+    "macos-aarch64" = {
+      sha256 = "17clq7n1n5ww22rh9gp5h9ljhjvggcik8amhd70pwl4cjgv9mhsv";
+      url = "https://github.com/oracle/graalpython/releases/download/graal-23.1.0/graalpy-community-23.1.0-macos-aarch64.tar.gz";
+    };
+    "macos-amd64" = {
+      sha256 = "16kp66l0176sbd8jzvq3y3z7d9zvkqzdaw8vrvnk2qkipa136n0k";
+      url = "https://github.com/oracle/graalpython/releases/download/graal-23.1.0/graalpy-community-23.1.0-macos-amd64.tar.gz";
+    };
+  };
+}
diff --git a/pkgs/development/compilers/graalvm/community-edition/graalvm-ce/hashes.nix b/pkgs/development/compilers/graalvm/community-edition/graalvm-ce/hashes.nix
new file mode 100644
index 000000000000..e98e87153009
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/graalvm-ce/hashes.nix
@@ -0,0 +1,22 @@
+# Generated by pkgs/development/compilers/graalvm/community-edition/update.sh script
+{
+  "version" = "21.0.0";
+  "graalvm-ce" = {
+    "linux-aarch64" = {
+      sha256 = "199h3d6zayw28xlyggldap6nafh5fnpfbshs0rsf94dfgv7r4kmv";
+      url = "https://github.com/graalvm/graalvm-ce-builds/releases/download/jdk-21.0.0/graalvm-community-jdk-21.0.0_linux-aarch64_bin.tar.gz";
+    };
+    "linux-x64" = {
+      sha256 = "06dkb1yimk5q3yzjk6kjsrs2pkbjxgz9jr5vj6wfb2y5ri0jjhkc";
+      url = "https://github.com/graalvm/graalvm-ce-builds/releases/download/jdk-21.0.0/graalvm-community-jdk-21.0.0_linux-x64_bin.tar.gz";
+    };
+    "macos-aarch64" = {
+      sha256 = "0dqgsp0bhqvv07b9kb0cxqm5cw47kapzbfbw13570ydgc0gfg3f5";
+      url = "https://github.com/graalvm/graalvm-ce-builds/releases/download/jdk-21.0.0/graalvm-community-jdk-21.0.0_macos-aarch64_bin.tar.gz";
+    };
+    "macos-x64" = {
+      sha256 = "1qbz3xfxj7nwb01cy99hd22k3pim8j43blcdcys48l8xcb234nlk";
+      url = "https://github.com/graalvm/graalvm-ce-builds/releases/download/jdk-21.0.0/graalvm-community-jdk-21.0.0_macos-x64_bin.tar.gz";
+    };
+  };
+}
diff --git a/pkgs/development/compilers/graalvm/community-edition/hashes-graaljs.nix b/pkgs/development/compilers/graalvm/community-edition/hashes-graaljs.nix
deleted file mode 100644
index 5ecfc4dffdda..000000000000
--- a/pkgs/development/compilers/graalvm/community-edition/hashes-graaljs.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-# Generated by pkgs/development/compilers/graalvm/community-edition/update.sh script
-{
-  "version" = "23.1.0";
-  "graaljs" = {
-    "linux-aarch64" = {
-      sha256 = "09q88nsbz0lrl866x3hqxm3hb5wpn4x5rp6pk69x1v6xzl58wzq2";
-      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graaljs-community-23.1.0-linux-aarch64.tar.gz";
-    };
-    "linux-amd64" = {
-      sha256 = "0zlk0gpxwjkh4wxsc310kl80ipgk5si1lmyx0q2hqsw9lm98n41g";
-      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graaljs-community-23.1.0-linux-amd64.tar.gz";
-    };
-    "macos-aarch64" = {
-      sha256 = "0ph3c6jgbvm3cliyqlccd2l292a7p0051l3sv7yf3318r6zrrk7m";
-      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graaljs-community-23.1.0-macos-aarch64.tar.gz";
-    };
-    "macos-amd64" = {
-      sha256 = "1y5mc92yync85ywcahvq8x9jlla0rzjd4g7cm6q7p21wvfwp4d5q";
-      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graaljs-community-23.1.0-macos-amd64.tar.gz";
-    };
-  };
-}
diff --git a/pkgs/development/compilers/graalvm/community-edition/hashes-graalnodejs.nix b/pkgs/development/compilers/graalvm/community-edition/hashes-graalnodejs.nix
deleted file mode 100644
index b9679ae0c3b3..000000000000
--- a/pkgs/development/compilers/graalvm/community-edition/hashes-graalnodejs.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-# Generated by pkgs/development/compilers/graalvm/community-edition/update.sh script
-{
-  "version" = "23.1.0";
-  "graalnodejs" = {
-    "linux-aarch64" = {
-      sha256 = "056x616pp0b25wsryzrfrfnjaxr3444fc3hmv8jspl4pjxjrais2";
-      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graalnodejs-community-23.1.0-linux-aarch64.tar.gz";
-    };
-    "linux-amd64" = {
-      sha256 = "1si2ifwihszv06sqd25mswibiqbxhxgj6yw829f8zrdhs0sra2nz";
-      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graalnodejs-community-23.1.0-linux-amd64.tar.gz";
-    };
-    "macos-aarch64" = {
-      sha256 = "1g6pql0pdxhxwpjqyfkaq07dar8sx2wipsyrjc7hmz3z7pjxcf5i";
-      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graalnodejs-community-23.1.0-macos-aarch64.tar.gz";
-    };
-    "macos-amd64" = {
-      sha256 = "1ffkdavrs92h3f5yil15v3i7r9aggkpfqd13gl5ipqlrk6pykhr7";
-      url = "https://github.com/oracle/graaljs/releases/download/graal-23.1.0/graalnodejs-community-23.1.0-macos-amd64.tar.gz";
-    };
-  };
-}
diff --git a/pkgs/development/compilers/graalvm/community-edition/hashes-graalpy.nix b/pkgs/development/compilers/graalvm/community-edition/hashes-graalpy.nix
deleted file mode 100644
index 3e543b44569b..000000000000
--- a/pkgs/development/compilers/graalvm/community-edition/hashes-graalpy.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-# Generated by pkgs/development/compilers/graalvm/community-edition/update.sh script
-{
-  "version" = "23.1.0";
-  "graalpy" = {
-    "linux-aarch64" = {
-      sha256 = "0n0zz86h7jsqgdiyj6vj7qw57ny40jpmfvylyxq70riy86a4zp67";
-      url = "https://github.com/oracle/graalpython/releases/download/graal-23.1.0/graalpy-community-23.1.0-linux-aarch64.tar.gz";
-    };
-    "linux-amd64" = {
-      sha256 = "0nnv255f2bqc4l88iw48f71874ryjn16bb8qn1yk7daj1pck80vj";
-      url = "https://github.com/oracle/graalpython/releases/download/graal-23.1.0/graalpy-community-23.1.0-linux-amd64.tar.gz";
-    };
-    "macos-aarch64" = {
-      sha256 = "17clq7n1n5ww22rh9gp5h9ljhjvggcik8amhd70pwl4cjgv9mhsv";
-      url = "https://github.com/oracle/graalpython/releases/download/graal-23.1.0/graalpy-community-23.1.0-macos-aarch64.tar.gz";
-    };
-    "macos-amd64" = {
-      sha256 = "16kp66l0176sbd8jzvq3y3z7d9zvkqzdaw8vrvnk2qkipa136n0k";
-      url = "https://github.com/oracle/graalpython/releases/download/graal-23.1.0/graalpy-community-23.1.0-macos-amd64.tar.gz";
-    };
-  };
-}
diff --git a/pkgs/development/compilers/graalvm/community-edition/hashes-graalvm-ce.nix b/pkgs/development/compilers/graalvm/community-edition/hashes-graalvm-ce.nix
deleted file mode 100644
index e98e87153009..000000000000
--- a/pkgs/development/compilers/graalvm/community-edition/hashes-graalvm-ce.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-# Generated by pkgs/development/compilers/graalvm/community-edition/update.sh script
-{
-  "version" = "21.0.0";
-  "graalvm-ce" = {
-    "linux-aarch64" = {
-      sha256 = "199h3d6zayw28xlyggldap6nafh5fnpfbshs0rsf94dfgv7r4kmv";
-      url = "https://github.com/graalvm/graalvm-ce-builds/releases/download/jdk-21.0.0/graalvm-community-jdk-21.0.0_linux-aarch64_bin.tar.gz";
-    };
-    "linux-x64" = {
-      sha256 = "06dkb1yimk5q3yzjk6kjsrs2pkbjxgz9jr5vj6wfb2y5ri0jjhkc";
-      url = "https://github.com/graalvm/graalvm-ce-builds/releases/download/jdk-21.0.0/graalvm-community-jdk-21.0.0_linux-x64_bin.tar.gz";
-    };
-    "macos-aarch64" = {
-      sha256 = "0dqgsp0bhqvv07b9kb0cxqm5cw47kapzbfbw13570ydgc0gfg3f5";
-      url = "https://github.com/graalvm/graalvm-ce-builds/releases/download/jdk-21.0.0/graalvm-community-jdk-21.0.0_macos-aarch64_bin.tar.gz";
-    };
-    "macos-x64" = {
-      sha256 = "1qbz3xfxj7nwb01cy99hd22k3pim8j43blcdcys48l8xcb234nlk";
-      url = "https://github.com/graalvm/graalvm-ce-builds/releases/download/jdk-21.0.0/graalvm-community-jdk-21.0.0_macos-x64_bin.tar.gz";
-    };
-  };
-}
diff --git a/pkgs/development/compilers/graalvm/community-edition/hashes-truffleruby.nix b/pkgs/development/compilers/graalvm/community-edition/hashes-truffleruby.nix
deleted file mode 100644
index ba99286d6a1e..000000000000
--- a/pkgs/development/compilers/graalvm/community-edition/hashes-truffleruby.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-# Generated by pkgs/development/compilers/graalvm/community-edition/update.sh script
-{
-  "version" = "23.1.0";
-  "truffleruby" = {
-    "linux-aarch64" = {
-      sha256 = "05q0xqm7qa9mw7v4kwyhbqsx27x19msf9rbbzq60dinp5724r721";
-      url = "https://github.com/oracle/truffleruby/releases/download/graal-23.1.0/truffleruby-community-23.1.0-linux-aarch64.tar.gz";
-    };
-    "linux-amd64" = {
-      sha256 = "0bfcqcax9424vsdqzr18mxkhi2wpzc4xaji98anm8mcjkyl1r89q";
-      url = "https://github.com/oracle/truffleruby/releases/download/graal-23.1.0/truffleruby-community-23.1.0-linux-amd64.tar.gz";
-    };
-    "macos-aarch64" = {
-      sha256 = "1nmqyn4vzwjsvq7dly8qn1xx973jg027xfbs988vf3nljnhkpq5l";
-      url = "https://github.com/oracle/truffleruby/releases/download/graal-23.1.0/truffleruby-community-23.1.0-macos-aarch64.tar.gz";
-    };
-    "macos-amd64" = {
-      sha256 = "1yj9nk670hgh9104s1j207mqldagfvvvscj4bfgf3jlbcq5hvlhn";
-      url = "https://github.com/oracle/truffleruby/releases/download/graal-23.1.0/truffleruby-community-23.1.0-macos-amd64.tar.gz";
-    };
-  };
-}
diff --git a/pkgs/development/compilers/graalvm/community-edition/truffleruby.nix b/pkgs/development/compilers/graalvm/community-edition/truffleruby.nix
deleted file mode 100644
index bb4a00325b7d..000000000000
--- a/pkgs/development/compilers/graalvm/community-edition/truffleruby.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, stdenv
-, graalvmCEPackages
-, libyaml
-, openssl
-, src
-, version
-}:
-
-graalvmCEPackages.buildGraalvmProduct {
-  inherit src version;
-  product = "truffleruby";
-
-  extraBuildInputs = [
-    libyaml
-    openssl
-  ];
-
-  preFixup = lib.optionalString stdenv.isLinux ''
-    patchelf $out/lib/mri/openssl.so \
-      --replace-needed libssl.so.10 libssl.so \
-      --replace-needed libcrypto.so.10 libcrypto.so
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    echo "Testing TruffleRuby"
-    # Fixup/silence warnings about wrong locale
-    export LANG=C
-    export LC_ALL=C
-    $out/bin/ruby -e 'puts(1 + 1)'
-    ${# broken in darwin with sandbox enabled
-      lib.optionalString stdenv.isLinux ''
-      echo '1 + 1' | $out/bin/irb
-    ''}
-  '';
-}
diff --git a/pkgs/development/compilers/graalvm/community-edition/truffleruby/default.nix b/pkgs/development/compilers/graalvm/community-edition/truffleruby/default.nix
new file mode 100644
index 000000000000..bb4a00325b7d
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/truffleruby/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, graalvmCEPackages
+, libyaml
+, openssl
+, src
+, version
+}:
+
+graalvmCEPackages.buildGraalvmProduct {
+  inherit src version;
+  product = "truffleruby";
+
+  extraBuildInputs = [
+    libyaml
+    openssl
+  ];
+
+  preFixup = lib.optionalString stdenv.isLinux ''
+    patchelf $out/lib/mri/openssl.so \
+      --replace-needed libssl.so.10 libssl.so \
+      --replace-needed libcrypto.so.10 libcrypto.so
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    echo "Testing TruffleRuby"
+    # Fixup/silence warnings about wrong locale
+    export LANG=C
+    export LC_ALL=C
+    $out/bin/ruby -e 'puts(1 + 1)'
+    ${# broken in darwin with sandbox enabled
+      lib.optionalString stdenv.isLinux ''
+      echo '1 + 1' | $out/bin/irb
+    ''}
+  '';
+}
diff --git a/pkgs/development/compilers/graalvm/community-edition/truffleruby/hashes.nix b/pkgs/development/compilers/graalvm/community-edition/truffleruby/hashes.nix
new file mode 100644
index 000000000000..ba99286d6a1e
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/truffleruby/hashes.nix
@@ -0,0 +1,22 @@
+# Generated by pkgs/development/compilers/graalvm/community-edition/update.sh script
+{
+  "version" = "23.1.0";
+  "truffleruby" = {
+    "linux-aarch64" = {
+      sha256 = "05q0xqm7qa9mw7v4kwyhbqsx27x19msf9rbbzq60dinp5724r721";
+      url = "https://github.com/oracle/truffleruby/releases/download/graal-23.1.0/truffleruby-community-23.1.0-linux-aarch64.tar.gz";
+    };
+    "linux-amd64" = {
+      sha256 = "0bfcqcax9424vsdqzr18mxkhi2wpzc4xaji98anm8mcjkyl1r89q";
+      url = "https://github.com/oracle/truffleruby/releases/download/graal-23.1.0/truffleruby-community-23.1.0-linux-amd64.tar.gz";
+    };
+    "macos-aarch64" = {
+      sha256 = "1nmqyn4vzwjsvq7dly8qn1xx973jg027xfbs988vf3nljnhkpq5l";
+      url = "https://github.com/oracle/truffleruby/releases/download/graal-23.1.0/truffleruby-community-23.1.0-macos-aarch64.tar.gz";
+    };
+    "macos-amd64" = {
+      sha256 = "1yj9nk670hgh9104s1j207mqldagfvvvscj4bfgf3jlbcq5hvlhn";
+      url = "https://github.com/oracle/truffleruby/releases/download/graal-23.1.0/truffleruby-community-23.1.0-macos-amd64.tar.gz";
+    };
+  };
+}
diff --git a/pkgs/development/compilers/graalvm/community-edition/update.sh b/pkgs/development/compilers/graalvm/community-edition/update.sh
index 8c648f996d9b..23c36c91a67f 100755
--- a/pkgs/development/compilers/graalvm/community-edition/update.sh
+++ b/pkgs/development/compilers/graalvm/community-edition/update.sh
@@ -29,9 +29,11 @@ verlte() {
 }
 
 readonly product="${1:-graalvm-ce}"
-readonly hashes_nix="hashes-$product.nix"
+readonly hashes_nix="$product/hashes.nix"
 readonly nixpkgs=../../../../..
 
+mkdir -p "$product"
+
 declare -r -A update_urls=(
   [graalvm-ce]="https://api.github.com/repos/graalvm/graalvm-ce-builds/releases/latest"
   [graaljs]="https://api.github.com/repos/oracle/graaljs/releases/latest"
