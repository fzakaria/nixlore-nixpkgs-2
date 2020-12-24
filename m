From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nameFromURL: drop use of nameFromURL in packages
Date: Thu, 24 Dec 2020 02:28:32 +0000
Message-ID: <107515.patch.7e7a6fb7f7d4@nixpkgs.nixlore.dev>
In-Reply-To: <107515@nixpkgs.nixlore.dev>
References: <107515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107515/commits/7e7a6fb7f7d480ecc6b09d866647a24056f24a8b
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../salut-a-toi/requirements.nix              | 21 ++++++++++---------
 pkgs/development/libraries/spdk/default.nix   |  1 +
 .../tools/poetry2nix/poetry2nix/overrides.nix |  3 ++-
 3 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/salut-a-toi/requirements.nix b/pkgs/applications/networking/instant-messengers/salut-a-toi/requirements.nix
index 1a6811182453..ed83553fff2c 100644
--- a/pkgs/applications/networking/instant-messengers/salut-a-toi/requirements.nix
+++ b/pkgs/applications/networking/instant-messengers/salut-a-toi/requirements.nix
@@ -7,10 +7,11 @@ let
   buildPythonPackage = pythonPackages.buildPythonPackage;
 
   xe = buildPythonPackage rec {
-    url = "http://www.blarg.net/%7Esteveha/xe-0.7.4.tar.gz";
-    name = stdenv.lib.nameFromURL url ".tar";
+    pname = "xe";
+    version = "0.7.4";
+
     src = fetchurl {
-      inherit url;
+      url = "http://www.blarg.net/%7Esteveha/${pname}-${version}.tar.gz";
       sha256 = "0v9878cl0y9cczdsr6xjy8v9l139lc23h4m5f86p4kpf2wlnpi42";
     };
 
@@ -26,12 +27,11 @@ let
 in {
 
   pyfeed = (buildPythonPackage rec {
-    url = "http://www.blarg.net/%7Esteveha/pyfeed-0.7.4.tar.gz";
-
-    name = stdenv.lib.nameFromURL url ".tar";
+    pname = "pyfeed";
+    version = "0.7.4";
 
     src = fetchurl {
-      inherit url;
+      url = "http://www.blarg.net/%7Esteveha/${pname}-${version}.tar.gz";
       sha256 = "1h4msq573m7wm46h3cqlx4rsn99f0l11rhdqgf50lv17j8a8vvy1";
     };
 
@@ -48,10 +48,11 @@ in {
   });
 
   wokkel = buildPythonPackage (rec {
-    url = "http://wokkel.ik.nu/releases/0.7.0/wokkel-0.7.0.tar.gz";
-    name = stdenv.lib.nameFromURL url ".tar";
+    pname = "wokkel";
+    version = "0.7.0";
+
     src = fetchurl {
-      inherit url;
+      url = "http://wokkel.ik.nu/releases/${version}/${pname}-${version}.tar.gz";
       sha256 = "0rnshrzw8605x05mpd8ndrx3ri8h6cx713mp8sl4f04f4gcrz8ml";
     };
 
diff --git a/pkgs/development/libraries/spdk/default.nix b/pkgs/development/libraries/spdk/default.nix
index 1b5abe16f370..06990008a7b8 100644
--- a/pkgs/development/libraries/spdk/default.nix
+++ b/pkgs/development/libraries/spdk/default.nix
@@ -15,6 +15,7 @@
 
 let
   dpdk-compat-patch = fetchurl {
+    name = "dpdk-compat-patch";
     url = "https://review.spdk.io/gerrit/plugins/gitiles/spdk/spdk/+/6acb9a58755856fb9316baf9dbbb7239dc6b9446%5E%21/?format=TEXT";
     sha256 = "18q0956fkjw19r29hp16x4pygkfv01alj9cld2wlqqyfgp41nhn0";
   };
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix
index 16d66c48af8b..fda7489dabed 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix
@@ -576,7 +576,8 @@ self: super:
     old:
     let
       blas = old.passthru.args.blas or pkgs.openblasCompat;
-      blasImplementation = lib.nameFromURL blas.name "-";
+      # FIXME: Could use blas.implementation or base.pname or lib.getName ?
+      blasImplementation = builtins.head (lib.splitString "-" blas.name);
       cfg = pkgs.writeTextFile {
         name = "site.cfg";
         text = (
