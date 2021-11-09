From: "Eduard Bopp" <contact@ebopp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kcat: rename from kafkacat
Date: Tue, 09 Nov 2021 13:54:11 +0000
Message-ID: <145195.patch.0474014f2295@nixpkgs.nixlore.dev>
In-Reply-To: <145195@nixpkgs.nixlore.dev>
References: <145195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145195/commits/0474014f2295b3d7af3c38e235c3c7e9a03ec87d
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kafkacat/default.nix | 30 ---------------------
 pkgs/development/tools/kcat/default.nix     | 30 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 ++-
 3 files changed, 33 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/tools/kafkacat/default.nix
 create mode 100644 pkgs/development/tools/kcat/default.nix

diff --git a/pkgs/development/tools/kafkacat/default.nix b/pkgs/development/tools/kafkacat/default.nix
deleted file mode 100644
index 5493bf24428d..000000000000
--- a/pkgs/development/tools/kafkacat/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, zlib, rdkafka, yajl, avro-c, libserdes }:
-
-stdenv.mkDerivation rec {
-  pname = "kafkacat";
-
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "edenhill";
-    repo = "kafkacat";
-    rev = version;
-    sha256 = "0z3bw00s269myfd1xqksjyznmgp74xfs09xqlq347adsgby3cmfs";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ zlib rdkafka yajl avro-c libserdes ];
-
-  preConfigure = ''
-    patchShebangs ./configure
-  '';
-
-  meta = with lib; {
-    description = "A generic non-JVM producer and consumer for Apache Kafka";
-    homepage = "https://github.com/edenhill/kafkacat";
-    license = licenses.bsd2;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ nyarly ];
-  };
-}
diff --git a/pkgs/development/tools/kcat/default.nix b/pkgs/development/tools/kcat/default.nix
new file mode 100644
index 000000000000..3e7c6fc1654c
--- /dev/null
+++ b/pkgs/development/tools/kcat/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, zlib, rdkafka, yajl, avro-c, libserdes }:
+
+stdenv.mkDerivation rec {
+  pname = "kcat";
+
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "edenhill";
+    repo = "kcat";
+    rev = version;
+    sha256 = "0z3bw00s269myfd1xqksjyznmgp74xfs09xqlq347adsgby3cmfs";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zlib rdkafka yajl avro-c libserdes ];
+
+  preConfigure = ''
+    patchShebangs ./configure
+  '';
+
+  meta = with lib; {
+    description = "A generic non-JVM producer and consumer for Apache Kafka";
+    homepage = "https://github.com/edenhill/kcat";
+    license = licenses.bsd2;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ nyarly ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb255be8b71f..160ca7fcd0e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14676,10 +14676,12 @@ with pkgs;
 
   k2tf = callPackage ../development/tools/misc/k2tf { };
 
-  kafkacat = callPackage ../development/tools/kafkacat { };
+  kafkacat = kcat;
 
   kati = callPackage ../development/tools/build-managers/kati { };
 
+  kcat = callPackage ../development/tools/kcat { };
+
   kcc = libsForQt5.callPackage ../applications/graphics/kcc { };
 
   kconfig-frontends = callPackage ../development/tools/misc/kconfig-frontends {
