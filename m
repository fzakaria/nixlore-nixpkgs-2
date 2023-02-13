From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scons: 4.3.0 -> 4.4.0
Date: Mon, 13 Feb 2023 23:53:25 +0000
Message-ID: <216244.patch.c7f6189dc43f@nixpkgs.nixlore.dev>
In-Reply-To: <216244@nixpkgs.nixlore.dev>
References: <216244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216244/commits/c7f6189dc43f0b355684d60215ad3a0545fed7b1
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/SCons/scons/releases/tag/4.4.0
---
 pkgs/development/tools/build-managers/scons/common.nix  | 4 ++--
 pkgs/development/tools/build-managers/scons/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/scons/common.nix b/pkgs/development/tools/build-managers/scons/common.nix
index 547341f2339a..2fe6d87939c7 100644
--- a/pkgs/development/tools/build-managers/scons/common.nix
+++ b/pkgs/development/tools/build-managers/scons/common.nix
@@ -1,4 +1,4 @@
-{ version, sha256 }:
+{ version, hash }:
 
 { fetchurl, python, lib }:
 
@@ -11,7 +11,7 @@ python.pkgs.buildPythonApplication rec {
       "mirror://sourceforge/project/scons/scons/${version}/SCons-${version}.tar.gz"
     else
       "mirror://sourceforge/scons/scons-${version}.tar.gz";
-    inherit sha256;
+    inherit hash;
   };
 
   setupHook = ./setup-hook.sh;
diff --git a/pkgs/development/tools/build-managers/scons/default.nix b/pkgs/development/tools/build-managers/scons/default.nix
index 50e1934115e9..1acc1fe43198 100644
--- a/pkgs/development/tools/build-managers/scons/default.nix
+++ b/pkgs/development/tools/build-managers/scons/default.nix
@@ -7,10 +7,10 @@ let
 in {
   scons_3_1_2 = (mkScons {
     version = "3.1.2";
-    sha256 = "1yzq2gg9zwz9rvfn42v5jzl3g4qf1khhny6zfbi2hib55zvg60bq";
+    hash = "sha256-eAHz9i9lRSjict94C+EMDpM36JdlC2Ldzunzn94T+Ps=";
   });
   scons_latest = mkScons {
-    version = "4.3.0";
-    sha256 = "1v5x2zqnlxg19i58782279x3zqyz2l3j79k41jf2k4a499sq3z1f";
+    version = "4.4.0";
+    hash = "sha256-PUOyMDqSSBbqDhs0X/BMmz4ntT6t8PJgEvwMKbAZaF8=";
   };
 }
