From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scons: 4.1.0 -> 4.3.0
Date: Mon, 13 Feb 2023 23:19:57 +0000
Message-ID: <216240.patch.f6047cfef08a@nixpkgs.nixlore.dev>
In-Reply-To: <216240@nixpkgs.nixlore.dev>
References: <216240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216240/commits/f6047cfef08a3d707e9a78c65744b4e6e49c756c
X-GitHub-Login: hesiod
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
index b0d6085250d2..50e1934115e9 100644
--- a/pkgs/development/tools/build-managers/scons/default.nix
+++ b/pkgs/development/tools/build-managers/scons/default.nix
@@ -10,7 +10,7 @@ in {
     sha256 = "1yzq2gg9zwz9rvfn42v5jzl3g4qf1khhny6zfbi2hib55zvg60bq";
   });
   scons_latest = mkScons {
-    version = "4.1.0";
-    sha256 = "11axk03142ziax6i3wwy9qpqp7r3i7h5jg9y2xzph9i15rv8vlkj";
+    version = "4.3.0";
+    sha256 = "1v5x2zqnlxg19i58782279x3zqyz2l3j79k41jf2k4a499sq3z1f";
   };
 }
