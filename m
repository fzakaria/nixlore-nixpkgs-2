From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scons: use python3
Date: Fri, 14 Jan 2022 18:43:35 +0000
Message-ID: <155025.patch.692f5e9c00cf@nixpkgs.nixlore.dev>
In-Reply-To: <155025@nixpkgs.nixlore.dev>
References: <155025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155025/commits/692f5e9c00cf70441a5d385b73ee0dd70969f7b9
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/scons/common.nix          |  6 +++---
 .../tools/build-managers/scons/default.nix         | 14 ++++++--------
 2 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/build-managers/scons/common.nix b/pkgs/development/tools/build-managers/scons/common.nix
index da276be7287c..43093241fcd7 100644
--- a/pkgs/development/tools/build-managers/scons/common.nix
+++ b/pkgs/development/tools/build-managers/scons/common.nix
@@ -1,8 +1,8 @@
 { version, sha256 }:
 
-{ fetchurl, python, lib }:
+{ fetchurl, python3, lib }:
 
-python.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "scons";
   inherit version;
 
@@ -32,7 +32,7 @@ python.pkgs.buildPythonApplication rec {
   passthru = {
     # expose the used python version so tools using this (and extensing scos with other python modules)
     # can use the exact same python version.
-    inherit python;
+    python = python3;
   };
 
   meta = with lib; {
diff --git a/pkgs/development/tools/build-managers/scons/default.nix b/pkgs/development/tools/build-managers/scons/default.nix
index da11bdb28aa1..8747227173c7 100644
--- a/pkgs/development/tools/build-managers/scons/default.nix
+++ b/pkgs/development/tools/build-managers/scons/default.nix
@@ -1,18 +1,16 @@
-{ callPackage, python2, python3 }:
+{ callPackage, python3 }:
 
 let
-  mkScons = args: callPackage (import ./common.nix args) {
-    python = python3;
-  };
+  mkScons = args: callPackage (import ./common.nix args) { };
 in {
-  scons_3_0_1 = (mkScons {
+  scons_3_0_1 = mkScons {
     version = "3.0.1";
     sha256 = "0wzid419mlwqw9llrg8gsx4nkzhqy16m4m40r0xnh6cwscw5wir4";
-  }).override { python = python2; };
-  scons_3_1_2 = (mkScons {
+  };
+  scons_3_1_2 = mkScons {
     version = "3.1.2";
     sha256 = "1yzq2gg9zwz9rvfn42v5jzl3g4qf1khhny6zfbi2hib55zvg60bq";
-  }).override { python = python2; };
+  };
   scons_latest = mkScons {
     version = "4.1.0";
     sha256 = "11axk03142ziax6i3wwy9qpqp7r3i7h5jg9y2xzph9i15rv8vlkj";
