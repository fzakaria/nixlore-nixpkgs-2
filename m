From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scons: 4.1.0 -> 4.3.0
Date: Mon, 07 Mar 2022 17:27:40 +0000
Message-ID: <163183.patch.7551f89fcdb5@nixpkgs.nixlore.dev>
In-Reply-To: <163183@nixpkgs.nixlore.dev>
References: <163183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163183/commits/7551f89fcdb56f87dae9800040d0bbfee629cfe0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/scons/common.nix  | 5 ++++-
 pkgs/development/tools/build-managers/scons/default.nix | 4 ++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/scons/common.nix b/pkgs/development/tools/build-managers/scons/common.nix
index da276be7287c..547341f2339a 100644
--- a/pkgs/development/tools/build-managers/scons/common.nix
+++ b/pkgs/development/tools/build-managers/scons/common.nix
@@ -7,7 +7,10 @@ python.pkgs.buildPythonApplication rec {
   inherit version;
 
   src = fetchurl {
-    url = "mirror://sourceforge/scons/${pname}-${version}.tar.gz";
+    url = if lib.versionAtLeast version "4.3.0" then
+      "mirror://sourceforge/project/scons/scons/${version}/SCons-${version}.tar.gz"
+    else
+      "mirror://sourceforge/scons/scons-${version}.tar.gz";
     inherit sha256;
   };
 
diff --git a/pkgs/development/tools/build-managers/scons/default.nix b/pkgs/development/tools/build-managers/scons/default.nix
index da11bdb28aa1..2099b6408c0f 100644
--- a/pkgs/development/tools/build-managers/scons/default.nix
+++ b/pkgs/development/tools/build-managers/scons/default.nix
@@ -14,7 +14,7 @@ in {
     sha256 = "1yzq2gg9zwz9rvfn42v5jzl3g4qf1khhny6zfbi2hib55zvg60bq";
   }).override { python = python2; };
   scons_latest = mkScons {
-    version = "4.1.0";
-    sha256 = "11axk03142ziax6i3wwy9qpqp7r3i7h5jg9y2xzph9i15rv8vlkj";
+    version = "4.3.0";
+    sha256 = "1v5x2zqnlxg19i58782279x3zqyz2l3j79k41jf2k4a499sq3z1f";
   };
 }
