From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mongodb: fix build and sanitize package
Date: Sun, 08 May 2022 01:11:58 +0000
Message-ID: <172009.patch.0852773662d6@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009/commits/0852773662d654c0062206520e590f9dd4b81363
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mongodb: fix build for 4.4

mongodb: fix build for 4.2

mongodb: fix build for 4.0

mongodb: 5.0.7 -> 5.0.8

mongodb: default to mongodb-5_0

mongodb: eol versions older than 4.0

mongodb: format and rename

mongodb: use gcc10 for 5.x

mongodb: use gcc10 only on linux

mongodb: update docs with eol and default version

mongodb: rename 5.0 to v5_0

mongodb: fix typo in doc

mongodb: change 5.x top level entry

mongodb: use stateversion to determine mongodb pkg

mongodb: use fetchpatch for gentoo patches

mongodb: drop local patch from gentoo

mongodb: rebase on master
---
 .../from_md/release-notes/rl-2205.section.xml |  9 +++++++
 .../manual/release-notes/rl-2205.section.md   |  2 ++
 nixos/modules/services/databases/mongodb.nix  | 12 +++++++--
 pkgs/servers/nosql/mongodb/4.4.nix            | 14 -----------
 pkgs/servers/nosql/mongodb/5.0.nix            | 25 -------------------
 .../mongodb/mongodb-4.0-glibc-2.34.patch      | 14 +++++++++++
 pkgs/servers/nosql/mongodb/mongodb.nix        |  2 +-
 pkgs/servers/nosql/mongodb/v4_4.nix           | 19 ++++++++++++++
 pkgs/servers/nosql/mongodb/v5_0.nix           | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++---
 10 files changed, 84 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/servers/nosql/mongodb/4.4.nix
 delete mode 100644 pkgs/servers/nosql/mongodb/5.0.nix
 create mode 100644 pkgs/servers/nosql/mongodb/mongodb-4.0-glibc-2.34.patch
 create mode 100644 pkgs/servers/nosql/mongodb/v4_4.nix
 create mode 100644 pkgs/servers/nosql/mongodb/v5_0.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 245250e70914..b6ff7d342035 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -2502,6 +2502,15 @@ sudo cp /var/lib/redis/dump.rdb /var/lib/redis-peertube/dump.rdb
           was updated to 0.3, adding support for audio and video calls.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          MongoDB’s packages were updated to each latest major version
+          and versions older than 4.0 marked with
+          <literal>meta.known Vulnerabilities</literal> to flag as EOLed
+          by upstream yet still in tree to provide a clean upgrade path,
+          also MongoDB 5.x is the default version from now on.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>services.mattermost.plugins</literal> has been added
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index e83a7cd43b87..79bac16dbf6d 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -892,6 +892,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The [Dino](https://dino.im) XMPP client was updated to 0.3, adding support for audio and video calls.
 
+- MongoDB's packages were updated to each latest major version and versions older than 4.0 marked with `meta.known Vulnerabilities` to flag as EOLed by upstream yet still in tree to provide a clean upgrade path, also MongoDB 5.x is the default version from now on.
+
 - `services.mattermost.plugins` has been added to allow the declarative installation of Mattermost plugins.
   Plugins are automatically repackaged using autoPatchelf.
 
diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index fccf85d482e0..45e4dfc35c8d 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -32,8 +32,7 @@ in
       enable = mkEnableOption "the MongoDB server";
 
       package = mkOption {
-        default = pkgs.mongodb;
-        defaultText = literalExpression "pkgs.mongodb";
+        example = literalExpression "pkgs.mongodb-5_0";
         type = types.package;
         description = "
           Which MongoDB derivation to use.
@@ -121,6 +120,15 @@ in
       }
     ];
 
+    services.mongodb.package =
+     # Note: when changing the default, make it conditional on
+     # ‘system.stateVersion’ to maintain compatibility with existing
+     # systems!
+     # Remember to change the default version at pkgs/top-level/all-packages.nix too between NixOS versions
+     mkDefault (if versionAtLeast config.system.stateVersion "22.05" then pkgs.mongodb-5_0
+           else if versionAtLeast config.system.stateVersion "21.11" then pkgs.mongodb-3_4
+           else throw "please set your desired package for state version ${config.system.stateVersion}");
+
     users.users.mongodb = mkIf (cfg.user == "mongodb")
       { name = "mongodb";
         isSystemUser = true;
diff --git a/pkgs/servers/nosql/mongodb/4.4.nix b/pkgs/servers/nosql/mongodb/4.4.nix
deleted file mode 100644
index 7dd74e24fc48..000000000000
--- a/pkgs/servers/nosql/mongodb/4.4.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools }:
-
-let
-  buildMongoDB = callPackage ./mongodb.nix {
-    inherit sasl boost Security CoreFoundation cctools;
-  };
-in
-buildMongoDB {
-  version = "4.4.13";
-  sha256 = "sha256-ebg3R6P+tjRvizDzsl7mZzhTfqIaRJPfHBu0IfRvtS8=";
-  patches = [
-    ./forget-build-dependencies-4-4.patch
-  ] ++ lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view-4-4.patch ];
-}
diff --git a/pkgs/servers/nosql/mongodb/5.0.nix b/pkgs/servers/nosql/mongodb/5.0.nix
deleted file mode 100644
index 6bb2294cfffa..000000000000
--- a/pkgs/servers/nosql/mongodb/5.0.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools }:
-
-let
-  buildMongoDB = callPackage ./mongodb.nix {
-    inherit sasl boost Security CoreFoundation cctools;
-  };
-  variants = if stdenv.isLinux then
-    {
-      version = "5.0.7";
-      sha256 = "sha256-1PeDBZJNqJXHH/cSh2e+WR0PfS/b7XuJEzkkbrRT/gc=";
-    }
-  else
-    {
-      version = "5.0.3"; # at least darwin has to stay on 5.0.3 until the SDK used by nixpkgs is bumped to 10.13
-      sha256 = "1p9pq0dfd6lynvnz5p1c8dqp4filzrz86j840xwxwx82dm1zl6p0";
-    };
-in
-buildMongoDB {
-  version = variants.version;
-  sha256 = variants.sha256;
-  patches = [
-    ./forget-build-dependencies-4-4.patch
-    ./asio-no-experimental-string-view-4-4.patch
-  ];
-}
diff --git a/pkgs/servers/nosql/mongodb/mongodb-4.0-glibc-2.34.patch b/pkgs/servers/nosql/mongodb/mongodb-4.0-glibc-2.34.patch
new file mode 100644
index 000000000000..8a09169ac3f9
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/mongodb-4.0-glibc-2.34.patch
@@ -0,0 +1,14 @@
+--- a/src/mongo/stdx/thread.h
++++ b/src/mongo/stdx/thread.h
+@@ -103,10 +103,7 @@ private:
+     //   .                     N   Y :      4,344 |  13,048 |     7,352
+     //   .                     Y   Y :      4,424 |  13,672 |     8,392
+     //   ( https://jira.mongodb.org/secure/attachment/233569/233569_stacktrace-writeup.txt )
+-    static constexpr std::size_t kMongoMinSignalStackSize = std::size_t{64} << 10;
+-
+-    static constexpr std::size_t kStackSize =
+-        std::max(kMongoMinSignalStackSize, std::size_t{MINSIGSTKSZ});
++    static constexpr std::size_t kStackSize = std::size_t{64} << 10;
+     std::unique_ptr<char[]> _stackStorage = std::make_unique<char[]>(kStackSize);
+ 
+ #else   // !MONGO_HAS_SIGALTSTACK
diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 28795890069d..93c8e17dab53 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -133,7 +133,7 @@ in stdenv.mkDerivation rec {
     description = "A scalable, high-performance, open source NoSQL database";
     homepage = "http://www.mongodb.org";
     inherit license;
-
+    knownVulnerabilities =  if (versionAtLeast version "4.0") then [] else [ "EOLed version, please check https://www.mongodb.com/support-policy/lifecycles and official docs on how to upgrade" ];
     maintainers = with maintainers; [ bluescreen303 offline cstrahan ];
     platforms = subtractLists systems.doubles.i686 systems.doubles.unix;
   };
diff --git a/pkgs/servers/nosql/mongodb/v4_4.nix b/pkgs/servers/nosql/mongodb/v4_4.nix
new file mode 100644
index 000000000000..8919fca05a22
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/v4_4.nix
@@ -0,0 +1,19 @@
+{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools, fetchpatch }:
+
+let
+  buildMongoDB = callPackage ./mongodb.nix {
+    inherit sasl boost Security CoreFoundation cctools;
+  };
+in
+buildMongoDB {
+  version = "4.4.13";
+  sha256 = "sha256-ebg3R6P+tjRvizDzsl7mZzhTfqIaRJPfHBu0IfRvtS8=";
+  patches = [
+    ./forget-build-dependencies-4-4.patch
+   (fetchpatch {
+      name = "mongodb-4.4.1-gcc11.patch";
+      url = "https://raw.githubusercontent.com/gentoo/gentoo/7168257cad6ea7c4856b01c5703d0ed5b764367c/dev-db/mongodb/files/mongodb-4.4.1-gcc11.patch";
+      sha256 = "sha256-RvfCP462RG+ZVjcb23DgCuxCdfPl2/UgH8N7FgCghGI=";
+    })
+  ] ++ lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view-4-4.patch ];
+}
diff --git a/pkgs/servers/nosql/mongodb/v5_0.nix b/pkgs/servers/nosql/mongodb/v5_0.nix
new file mode 100644
index 000000000000..a1a2c311d07a
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/v5_0.nix
@@ -0,0 +1,25 @@
+{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools }:
+
+let
+  buildMongoDB = callPackage ./mongodb.nix {
+    inherit sasl boost Security CoreFoundation cctools stdenv;
+  };
+  variants = if stdenv.isLinux then
+    {
+      version = "5.0.8";
+      sha256 = "sha256-ku8ZQ4VZfwSbymBNT/aG9jAn5JSEMdWJzsXNYDKGRZE=";
+    }
+  else
+    {
+      version = "5.0.3"; # at least darwin has to stay on 5.0.3 until the SDK used by nixpkgs is bumped to 10.13
+      sha256 = "1p9pq0dfd6lynvnz5p1c8dqp4filzrz86j840xwxwx82dm1zl6p0";
+    };
+in
+buildMongoDB {
+  version = variants.version;
+  sha256 = variants.sha256;
+  patches = [
+    ./forget-build-dependencies-4-4.patch
+    ./asio-no-experimental-string-view-4-4.patch
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ef217b2f6f4..f6b9bad57e23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22564,7 +22564,7 @@ with pkgs;
   ;
   mariadb = mariadb_106;
 
-  mongodb = hiPrio mongodb-3_4;
+  mongodb = hiPrio mongodb-5_0;
 
   mongodb-3_4 = callPackage ../servers/nosql/mongodb/v3_4.nix {
     sasl = cyrus_sasl;
@@ -22594,16 +22594,17 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
-  mongodb-4_4 = callPackage ../servers/nosql/mongodb/4.4.nix {
+  mongodb-4_4 = callPackage ../servers/nosql/mongodb/v4_4.nix {
     sasl = cyrus_sasl;
     boost = boost17x.override { enableShared = false; };
     inherit (darwin) cctools;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
-  mongodb-5_0 = callPackage ../servers/nosql/mongodb/5.0.nix {
+  mongodb-5_0 = callPackage ../servers/nosql/mongodb/v5_0.nix {
     sasl = cyrus_sasl;
     boost = boost17x.override { enableShared = false; };
+    stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;
     inherit (darwin) cctools;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
