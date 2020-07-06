From: "lucperkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apachePulsar: 2.6.0
Date: Mon, 06 Jul 2020 02:55:32 +0000
Message-ID: <92393.patch.8bd97e18970d@nixpkgs.nixlore.dev>
In-Reply-To: <92393@nixpkgs.nixlore.dev>
References: <92393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92393/commits/8bd97e18970d2278a5bf8918253ddadb65d91312
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucperkins <lucperkins@gmail.com>
---
 maintainers/maintainer-list.nix        |  6 +++++
 nixos/modules/misc/ids.nix             |  2 ++
 pkgs/servers/apache-pulsar/default.nix | 32 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  3 +++
 4 files changed, 43 insertions(+)
 create mode 100644 pkgs/servers/apache-pulsar/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8e5c7d99878a..29bd2d5a8be0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4667,6 +4667,12 @@
     githubId = 10626;
     name = "Andreas Wagner";
   };
+  lperkins = {
+    email = "lucperkins@gmail.com";
+    github = "lucperkins";
+    githubId = 1523104;
+    name = "Luc Perkins";
+  };
   lschuermann = {
     email = "leon.git@is.currently.online";
     github = "lschuermann";
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 3409e7ba22ea..ce2038e33d03 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -345,6 +345,7 @@ in
       zoneminder = 314;
       paperless = 315;
       #mailman = 316;  # removed 2019-08-30
+      apache-pulsar = 317;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -645,6 +646,7 @@ in
       zoneminder = 314;
       paperless = 315;
       #mailman = 316;  # removed 2019-08-30
+      apache-pulsar = 317;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/pkgs/servers/apache-pulsar/default.nix b/pkgs/servers/apache-pulsar/default.nix
new file mode 100644
index 000000000000..17d25e97754d
--- /dev/null
+++ b/pkgs/servers/apache-pulsar/default.nix
@@ -0,0 +1,32 @@
+{ fetchurl, stdenv, version ? "2.6.0" }:
+
+let
+  versionMap = {
+    "2.6.0" = {
+      sha512 = "6c86a31ef6a9ffac2fb6830026d8d522e561a8cfbd5caed463ed78aa4de98829cf6e35ec7e7f65e99a8f3282d7cbf7a2bbc32a81d6d431e02f8bec445aed9552";
+    };
+  };
+
+  sha512 = versionMap.${version}.sha512;
+in
+  stdenv.mkDerivation {
+    name = "apache-pulsar";
+
+    src = fetchurl {
+      url = "https://www.apache.org/dyn/mirrors/mirrors.cgi?action=download&filename=pulsar/pulsar-${version}/apache-pulsar-${version}-bin.tar.gz";
+      sha512 = sha512;
+    };
+
+    installPhase = ''
+      mkdir -p $out
+      cp -R * $out
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = "https://pulsar.apache.org";
+      description = "An open source distributed pub-sub messaging system";
+      license = licenses.asl20;
+      platforms = platforms.unix;
+      maintainers = with maintainers; [ lperkins ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d964b5baeb3..da4a0e7446b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10067,6 +10067,9 @@ in
   apacheKafka_2_3 = callPackage ../servers/apache-kafka { majorVersion = "2.3"; };
   apacheKafka_2_4 = callPackage ../servers/apache-kafka { majorVersion = "2.4"; };
 
+  apachePulsar = apachePulsar_2_6;
+  apachePulsar_2_6 = callPackage ../servers/apache-pulsar { version = "2.6.0"; };
+
   kt = callPackage ../tools/misc/kt {};
 
   argbash = callPackage ../development/tools/misc/argbash {};
