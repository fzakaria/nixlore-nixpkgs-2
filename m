From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-loki: fix build with go 1.15
Date: Sat, 20 Feb 2021 18:47:11 +0000
Message-ID: <113812.patch.a81320033549@nixpkgs.nixlore.dev>
In-Reply-To: <113812@nixpkgs.nixlore.dev>
References: <113812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113812/commits/a81320033549e648accafc236b537ee19332e886
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

partial backport of 09bbd4017fa5a6c76cc586b331a439c2ab7c9556
---
 pkgs/servers/monitoring/loki/default.nix | 16 +++++++++++++++-
 pkgs/top-level/all-packages.nix          |  4 +---
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
index ec9d56f2cbb7..5b5e4ba3ff33 100644
--- a/pkgs/servers/monitoring/loki/default.nix
+++ b/pkgs/servers/monitoring/loki/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildGoPackage, fetchFromGitHub, makeWrapper, systemd }:
+{ stdenv, lib, buildGoPackage, fetchFromGitHub, fetchpatch, makeWrapper, systemd }:
 
 buildGoPackage rec {
   version = "1.6.1";
@@ -20,6 +20,20 @@ buildGoPackage rec {
       '"lo"'
   '';
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/grafana/loki/pull/2647
+      url = "https://github.com/grafana/loki/commit/85696d00eb5c3aa4aa6289e12b3656a42f581e58.patch";
+      sha256 = "1drkc1qdmfbh243kwd3v58ycgf7pbq1rd9f9j4ahcqbwfkhbi7di";
+    })
+    (fetchpatch {
+      # Fix expected return value in Test_validateDropConfig
+      # https://github.com/grafana/loki/issues/2519
+      url = "https://github.com/grafana/loki/commit/1316c0f0c5cda7c272c4873ea910211476fc1db8.patch";
+      sha256 = "06hwga58qpmivbhyjgyqzb75602hy8212a4b5vh99y9pnn6c913h";
+    })
+  ];
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = stdenv.lib.optionals stdenv.isLinux [ systemd.dev ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4c749cd4687..7d76c6d1ee23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16431,9 +16431,7 @@ in
 
   grafana-agent = callPackage ../servers/monitoring/grafana-agent { };
 
-  grafana-loki = callPackage ../servers/monitoring/loki {
-    buildGoPackage = buildGo114Package;
-  };
+  grafana-loki = callPackage ../servers/monitoring/loki { };
 
   grafana_reporter = callPackage ../servers/monitoring/grafana-reporter { };
 
