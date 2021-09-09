From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] peertube: Lock esbuild to correct version
Date: Thu, 09 Sep 2021 20:08:31 +0000
Message-ID: <137220.patch.6d5cc8563793@nixpkgs.nixlore.dev>
In-Reply-To: <137220@nixpkgs.nixlore.dev>
References: <137220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137220/commits/6d5cc8563793504db9e9d82cd96acc32bb989c0b
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/peertube/client.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/peertube/client.nix b/pkgs/servers/peertube/client.nix
index 6b63e672b544..fde8fa4a1e5f 100644
--- a/pkgs/servers/peertube/client.nix
+++ b/pkgs/servers/peertube/client.nix
@@ -1,4 +1,4 @@
-{ yarnModulesConfig, mkYarnModulesFixed, server, sources, version, nodejs, stdenv, esbuild }:
+{ yarnModulesConfig, mkYarnModulesFixed, fetchFromGitHub, server, sources, version, nodejs, stdenv, esbuild }:
 rec {
   modules = mkYarnModulesFixed rec {
     inherit version;
@@ -9,12 +9,23 @@ rec {
     yarnNix = ./client/yarn.nix;
     pkgConfig = yarnModulesConfig;
   };
-  dist = stdenv.mkDerivation {
+  dist = let
+    esbuild_locked = esbuild.overrideAttrs (old: rec {
+      version = "0.12.17";
+
+      src = fetchFromGitHub {
+        owner = "evanw";
+        repo = "esbuild";
+        rev = "v${version}";
+        sha256 = "sha256-wZOBjNOgGmwIQNCrhzwGPmI/fW/yZiDqq8l4oSDTvZs=";
+      };
+    });
+  in stdenv.mkDerivation {
     inherit version;
     pname = "peertube-client";
     src = sources;
     buildPhase = ''
-      export ESBUILD_BINARY_PATH="${esbuild}/bin/esbuild"
+      export ESBUILD_BINARY_PATH="${esbuild_locked}/bin/esbuild"
       ln -s ${server.modules}/node_modules .
       cp -a ${modules}/node_modules client/
       chmod -R +w client/node_modules
