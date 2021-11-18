From: "Luke Gorrie" <luke@nuddy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lispPackages.magicl: init at v0.9.1
Date: Thu, 18 Nov 2021 19:43:43 +0000
Message-ID: <146527.patch.d67cdd2191c9@nixpkgs.nixlore.dev>
In-Reply-To: <146527@nixpkgs.nixlore.dev>
References: <146527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146527/commits/d67cdd2191c9fd60f731050b62afec54d9f9c46a
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../abstract-classes.nix                      | 28 +++++++++
 .../quicklisp-to-nix-output/cffi-libffi.nix   | 33 ++++++++++
 .../quicklisp-to-nix-output/interface.nix     | 28 +++++++++
 .../quicklisp-to-nix-output/magicl.nix        | 44 +++++++++++++
 .../quicklisp-to-nix-output/policy-cond.nix   | 26 ++++++++
 .../quicklisp-to-nix-overrides.nix            | 16 ++++-
 .../lisp-modules/quicklisp-to-nix-systems.txt |  1 +
 .../lisp-modules/quicklisp-to-nix.nix         | 61 +++++++++++++++++++
 8 files changed, 236 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/lisp-modules/quicklisp-to-nix-output/abstract-classes.nix
 create mode 100644 pkgs/development/lisp-modules/quicklisp-to-nix-output/cffi-libffi.nix
 create mode 100644 pkgs/development/lisp-modules/quicklisp-to-nix-output/interface.nix
 create mode 100644 pkgs/development/lisp-modules/quicklisp-to-nix-output/magicl.nix
 create mode 100644 pkgs/development/lisp-modules/quicklisp-to-nix-output/policy-cond.nix

diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/abstract-classes.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/abstract-classes.nix
new file mode 100644
index 000000000000..adba074572a4
--- /dev/null
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/abstract-classes.nix
@@ -0,0 +1,28 @@
+/* Generated file. */
+args @ { fetchurl, ... }:
+rec {
+  baseName = "abstract-classes";
+  version = "cl-20190307-hg";
+
+  description = "Extends the MOP to allow `abstract` and `final` classes.";
+
+  deps = [ args."closer-mop" ];
+
+  src = fetchurl {
+    url = "http://beta.quicklisp.org/archive/cl-abstract-classes/2019-03-07/cl-abstract-classes-20190307-hg.tgz";
+    sha256 = "0p0ml54j049anzjhdp54q36p3pbwqdikvyi9rk9jv6kxrgd07qdx";
+  };
+
+  packageName = "abstract-classes";
+
+  asdFilesToKeep = ["abstract-classes.asd"];
+  overrides = x: x;
+}
+/* (SYSTEM abstract-classes DESCRIPTION
+    Extends the MOP to allow `abstract` and `final` classes. SHA256
+    0p0ml54j049anzjhdp54q36p3pbwqdikvyi9rk9jv6kxrgd07qdx URL
+    http://beta.quicklisp.org/archive/cl-abstract-classes/2019-03-07/cl-abstract-classes-20190307-hg.tgz
+    MD5 9f70affac8015d8fc4e29f16c642890e NAME abstract-classes FILENAME
+    abstract-classes DEPS ((NAME closer-mop FILENAME closer-mop)) DEPENDENCIES
+    (closer-mop) VERSION cl-20190307-hg SIBLINGS (singleton-classes) PARASITES
+    NIL) */
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/cffi-libffi.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cffi-libffi.nix
new file mode 100644
index 000000000000..444f2fc7e83b
--- /dev/null
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cffi-libffi.nix
@@ -0,0 +1,33 @@
+/* Generated file. */
+args @ { fetchurl, ... }:
+rec {
+  baseName = "cffi-libffi";
+  version = "cffi_0.24.1";
+
+  description = "Foreign structures by value";
+
+  deps = [ args."alexandria" args."babel" args."cffi" args."cffi-grovel" args."cffi-toolchain" args."trivial-features" ];
+
+  src = fetchurl {
+    url = "http://beta.quicklisp.org/archive/cffi/2021-04-11/cffi_0.24.1.tgz";
+    sha256 = "1ir8a4rrnilj9f8rv1hh6fhkg2wp8z8zcf9hiijcix50pabxq8qh";
+  };
+
+  packageName = "cffi-libffi";
+
+  asdFilesToKeep = ["cffi-libffi.asd"];
+  overrides = x: x;
+}
+/* (SYSTEM cffi-libffi DESCRIPTION Foreign structures by value SHA256
+    1ir8a4rrnilj9f8rv1hh6fhkg2wp8z8zcf9hiijcix50pabxq8qh URL
+    http://beta.quicklisp.org/archive/cffi/2021-04-11/cffi_0.24.1.tgz MD5
+    c3df5c460e00e5af8b8bd2cd03a4b5cc NAME cffi-libffi FILENAME cffi-libffi DEPS
+    ((NAME alexandria FILENAME alexandria) (NAME babel FILENAME babel)
+     (NAME cffi FILENAME cffi) (NAME cffi-grovel FILENAME cffi-grovel)
+     (NAME cffi-toolchain FILENAME cffi-toolchain)
+     (NAME trivial-features FILENAME trivial-features))
+    DEPENDENCIES
+    (alexandria babel cffi cffi-grovel cffi-toolchain trivial-features) VERSION
+    cffi_0.24.1 SIBLINGS
+    (cffi-examples cffi-grovel cffi-tests cffi-toolchain cffi-uffi-compat cffi)
+    PARASITES NIL) */
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/interface.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/interface.nix
new file mode 100644
index 000000000000..cbf015507101
--- /dev/null
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/interface.nix
@@ -0,0 +1,28 @@
+/* Generated file. */
+args @ { fetchurl, ... }:
+rec {
+  baseName = "interface";
+  version = "20190307-hg";
+
+  description = "A system for defining interfaces.";
+
+  deps = [ args."alexandria" args."global-vars" ];
+
+  src = fetchurl {
+    url = "http://beta.quicklisp.org/archive/interface/2019-03-07/interface-20190307-hg.tgz";
+    sha256 = "0h9i6vmc89yaiba2l3yh47gq8vnj7lmfky8g1pp96ky53h043608";
+  };
+
+  packageName = "interface";
+
+  asdFilesToKeep = ["interface.asd"];
+  overrides = x: x;
+}
+/* (SYSTEM interface DESCRIPTION A system for defining interfaces. SHA256
+    0h9i6vmc89yaiba2l3yh47gq8vnj7lmfky8g1pp96ky53h043608 URL
+    http://beta.quicklisp.org/archive/interface/2019-03-07/interface-20190307-hg.tgz
+    MD5 2171f1127f13b79c82c56302b629c18b NAME interface FILENAME interface DEPS
+    ((NAME alexandria FILENAME alexandria)
+     (NAME global-vars FILENAME global-vars))
+    DEPENDENCIES (alexandria global-vars) VERSION 20190307-hg SIBLINGS NIL
+    PARASITES NIL) */
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/magicl.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/magicl.nix
new file mode 100644
index 000000000000..c56bd58bc0fb
--- /dev/null
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/magicl.nix
@@ -0,0 +1,44 @@
+/* Generated file. */
+args @ { fetchurl, ... }:
+rec {
+  baseName = "magicl";
+  version = "v0.9.1";
+
+  parasites = [ "magicl/core" "magicl/ext" "magicl/ext-blas" "magicl/ext-expokit" "magicl/ext-lapack" ];
+
+  description = "Matrix Algebra proGrams In Common Lisp";
+
+  deps = [ args."abstract-classes" args."alexandria" args."babel" args."cffi" args."cffi-grovel" args."cffi-libffi" args."cffi-toolchain" args."closer-mop" args."global-vars" args."interface" args."policy-cond" args."trivial-features" ];
+
+  src = fetchurl {
+    url = "http://beta.quicklisp.org/archive/magicl/2021-04-11/magicl-v0.9.1.tgz";
+    sha256 = "1vsi82l7w1ijp3f7f8hi9pm91www3a9fb8nnljiwypnjrjbrkwld";
+  };
+
+  packageName = "magicl";
+
+  asdFilesToKeep = ["magicl.asd"];
+  overrides = x: x;
+}
+/* (SYSTEM magicl DESCRIPTION Matrix Algebra proGrams In Common Lisp SHA256
+    1vsi82l7w1ijp3f7f8hi9pm91www3a9fb8nnljiwypnjrjbrkwld URL
+    http://beta.quicklisp.org/archive/magicl/2021-04-11/magicl-v0.9.1.tgz MD5
+    5b28a64d6577cc9b97b7719a82ae4d1c NAME magicl FILENAME magicl DEPS
+    ((NAME abstract-classes FILENAME abstract-classes)
+     (NAME alexandria FILENAME alexandria) (NAME babel FILENAME babel)
+     (NAME cffi FILENAME cffi) (NAME cffi-grovel FILENAME cffi-grovel)
+     (NAME cffi-libffi FILENAME cffi-libffi)
+     (NAME cffi-toolchain FILENAME cffi-toolchain)
+     (NAME closer-mop FILENAME closer-mop)
+     (NAME global-vars FILENAME global-vars)
+     (NAME interface FILENAME interface)
+     (NAME policy-cond FILENAME policy-cond)
+     (NAME trivial-features FILENAME trivial-features))
+    DEPENDENCIES
+    (abstract-classes alexandria babel cffi cffi-grovel cffi-libffi
+     cffi-toolchain closer-mop global-vars interface policy-cond
+     trivial-features)
+    VERSION v0.9.1 SIBLINGS
+    (magicl-examples magicl-gen magicl-tests magicl-transcendental) PARASITES
+    (magicl/core magicl/ext magicl/ext-blas magicl/ext-expokit
+     magicl/ext-lapack)) */
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/policy-cond.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/policy-cond.nix
new file mode 100644
index 000000000000..6c94856f3ecb
--- /dev/null
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/policy-cond.nix
@@ -0,0 +1,26 @@
+/* Generated file. */
+args @ { fetchurl, ... }:
+rec {
+  baseName = "policy-cond";
+  version = "20200427-git";
+
+  description = "Tools to insert code based on compiler policy.";
+
+  deps = [ ];
+
+  src = fetchurl {
+    url = "http://beta.quicklisp.org/archive/policy-cond/2020-04-27/policy-cond-20200427-git.tgz";
+    sha256 = "10cyb84grz306wkz2wmhf6njvgav51yn3fk0fg3fp1q2xzcnq7y1";
+  };
+
+  packageName = "policy-cond";
+
+  asdFilesToKeep = ["policy-cond.asd"];
+  overrides = x: x;
+}
+/* (SYSTEM policy-cond DESCRIPTION
+    Tools to insert code based on compiler policy. SHA256
+    10cyb84grz306wkz2wmhf6njvgav51yn3fk0fg3fp1q2xzcnq7y1 URL
+    http://beta.quicklisp.org/archive/policy-cond/2020-04-27/policy-cond-20200427-git.tgz
+    MD5 c62090127d03b788518ac1257f49eda2 NAME policy-cond FILENAME policy-cond
+    DEPS NIL DEPENDENCIES NIL VERSION 20200427-git SIBLINGS NIL PARASITES NIL) */
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
index e9cdf50b15ab..cae3b153faaf 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
@@ -113,7 +113,17 @@ $out/lib/common-lisp/query-fs"
       '';
     };
   };
-  cffi = addNativeLibs [pkgs.libffi];
+  cffi-libffi = x: {
+    # Current upstream version only finds libffi.so.7 not libffi.so.8...
+    propagatedBuildInputs = [ (pkgs.libffi.overrideAttrs (oldAttrs: rec {
+      version = "3.3";
+      src = pkgs.fetchurl {
+        url = "https://sourceware.org/pub/libffi/libffi-3.3.tar.gz";
+        sha256 = "0mi0cpf8aa40ljjmzxb7im6dbj45bb0kllcd09xgmp834y9agyvj";
+      };
+    })
+    )];
+  };
   cl-mysql = x: {
     propagatedBuildInputs = [pkgs.libmysqlclient];
     overrides = y: (x.overrides y) // {
@@ -292,6 +302,10 @@ $out/lib/common-lisp/query-fs"
     };
   };
   lla = addNativeLibs [ pkgs.openblas ];
+  magicl = x: {
+    parasites = [ "magicl/core" "magicl/ext" "magicl/ext-blas" "magicl/ext-lapack" "magicl/ext-expokit" ];
+    propagatedBuildInputs = [ pkgs.gfortran pkgs.openblas pkgs.libffi ];
+  };
   uax-15 = x: {
     overrides = y: (x.overrides y) // {
       postPatch = ''
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-systems.txt b/pkgs/development/lisp-modules/quicklisp-to-nix-systems.txt
index 2e02fa02e42a..435e87c7abee 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-systems.txt
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-systems.txt
@@ -165,6 +165,7 @@ local-time
 log4cl
 lparallel
 lquery
+magicl
 marshal
 md5
 metabang-bind
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix.nix b/pkgs/development/lisp-modules/quicklisp-to-nix.nix
index 8b75a94de6de..bcd6aeb9f401 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix.nix
@@ -277,6 +277,47 @@ let quicklisp-to-nix-packages = rec {
        }));
 
 
+  "policy-cond" = buildLispPackage
+    ((f: x: (x // (f x)))
+       (qlOverrides."policy-cond" or (x: {}))
+       (import ./quicklisp-to-nix-output/policy-cond.nix {
+         inherit fetchurl;
+       }));
+
+
+  "interface" = buildLispPackage
+    ((f: x: (x // (f x)))
+       (qlOverrides."interface" or (x: {}))
+       (import ./quicklisp-to-nix-output/interface.nix {
+         inherit fetchurl;
+           "alexandria" = quicklisp-to-nix-packages."alexandria";
+           "global-vars" = quicklisp-to-nix-packages."global-vars";
+       }));
+
+
+  "cffi-libffi" = buildLispPackage
+    ((f: x: (x // (f x)))
+       (qlOverrides."cffi-libffi" or (x: {}))
+       (import ./quicklisp-to-nix-output/cffi-libffi.nix {
+         inherit fetchurl;
+           "alexandria" = quicklisp-to-nix-packages."alexandria";
+           "babel" = quicklisp-to-nix-packages."babel";
+           "cffi" = quicklisp-to-nix-packages."cffi";
+           "cffi-grovel" = quicklisp-to-nix-packages."cffi-grovel";
+           "cffi-toolchain" = quicklisp-to-nix-packages."cffi-toolchain";
+           "trivial-features" = quicklisp-to-nix-packages."trivial-features";
+       }));
+
+
+  "abstract-classes" = buildLispPackage
+    ((f: x: (x // (f x)))
+       (qlOverrides."abstract-classes" or (x: {}))
+       (import ./quicklisp-to-nix-output/abstract-classes.nix {
+         inherit fetchurl;
+           "closer-mop" = quicklisp-to-nix-packages."closer-mop";
+       }));
+
+
   "cl-num-utils" = buildLispPackage
     ((f: x: (x // (f x)))
        (qlOverrides."cl-num-utils" or (x: {}))
@@ -2624,6 +2665,26 @@ let quicklisp-to-nix-packages = rec {
        }));
 
 
+  "magicl" = buildLispPackage
+    ((f: x: (x // (f x)))
+       (qlOverrides."magicl" or (x: {}))
+       (import ./quicklisp-to-nix-output/magicl.nix {
+         inherit fetchurl;
+           "abstract-classes" = quicklisp-to-nix-packages."abstract-classes";
+           "alexandria" = quicklisp-to-nix-packages."alexandria";
+           "babel" = quicklisp-to-nix-packages."babel";
+           "cffi" = quicklisp-to-nix-packages."cffi";
+           "cffi-grovel" = quicklisp-to-nix-packages."cffi-grovel";
+           "cffi-libffi" = quicklisp-to-nix-packages."cffi-libffi";
+           "cffi-toolchain" = quicklisp-to-nix-packages."cffi-toolchain";
+           "closer-mop" = quicklisp-to-nix-packages."closer-mop";
+           "global-vars" = quicklisp-to-nix-packages."global-vars";
+           "interface" = quicklisp-to-nix-packages."interface";
+           "policy-cond" = quicklisp-to-nix-packages."policy-cond";
+           "trivial-features" = quicklisp-to-nix-packages."trivial-features";
+       }));
+
+
   "lquery" = buildLispPackage
     ((f: x: (x // (f x)))
        (qlOverrides."lquery" or (x: {}))
