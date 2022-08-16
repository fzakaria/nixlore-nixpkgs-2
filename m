From: "Alexo" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] dockerTools: add support for ARM variants
Date: Tue, 16 Aug 2022 14:49:12 +0000
Message-ID: <186975.patch.f818cb157252@nixpkgs.nixlore.dev>
In-Reply-To: <186975@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975/commits/f818cb157252a2c7aa2faac5847b189a901501ee
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dockerTools: reformat file according to EditorConfig
---
 doc/builders/images/dockertools.section.md     | 18 ++++++++++--------
 pkgs/build-support/docker/default.nix          | 13 ++++++++++++-
 pkgs/build-support/docker/examples.nix         | 11 +++++++++++
 .../docker/stream_layered_image.py             |  1 +
 4 files changed, 34 insertions(+), 9 deletions(-)

diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
index d8deb6cfbc8c..8cbc528cf628 100644
--- a/doc/builders/images/dockertools.section.md
+++ b/doc/builders/images/dockertools.section.md
@@ -236,14 +236,14 @@ Its parameters are described in the example below:
 
 ```nix
 pullImage {
-  imageName = "nixos/nix";
-  imageDigest =
-    "sha256:20d9485b25ecfd89204e843a962c1bd70e9cc6858d65d7f5fadc340246e2116b";
-  finalImageName = "nix";
-  finalImageTag = "1.11";
-  sha256 = "0mqjy3zq2v6rrhizgb9nvhczl87lcfphq9601wcprdika2jz7qh8";
+  imageName = "docker.io/library/busybox";
+  imageDigest = "sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693";
+  sha256 = "sha256-9T6tP/xnZwaTH+qkbkVuXhCk+qZGE3WBY8T+Ug4qCmc=";
+  finalImageName = "docker.io/library/busybox";
+  finalImageTag = "stable-uclibc";
   os = "linux";
-  arch = "x86_64";
+  arch ="arm";
+  variant = "v7";
 }
 ```
 
@@ -259,7 +259,9 @@ pullImage {
 
 - `os`, if specified, is the operating system of the fetched image. By default it's `linux`.
 
-- `arch`, if specified, is the cpu architecture of the fetched image. By default it's `x86_64`.
+- `arch`, if specified, is the cpu architecture of the fetched image. By default it's the host machine cpu architecture.
+
+- `variant`, if specified, is the cpu architecture variant of the fetched image. By default it's null
 
 `nix-prefetch-docker` command can be used to get required image parameters:
 
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 39008df74f17..9a88340e3cc5 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -23,6 +23,7 @@
 , shadow
 , skopeo
 , storeDir ? builtins.storeDir
+, stdenv
 , substituteAll
 , symlinkJoin
 , tarsum
@@ -75,6 +76,13 @@ let
   # mapping from the go package.
   defaultArch = go.GOARCH;
 
+  # Add ARM variant support (e.g. v8, v7...)
+  defaultVariant =
+    if stdenv.hostPlatform.parsed.cpu.version != null then
+      "v${stdenv.hostPlatform.parsed.cpu.version}"
+    else
+      "";
+
 in
 rec {
   examples = callPackage ./examples.nix {
@@ -101,7 +109,7 @@ rec {
     , sha256
     , os ? "linux"
     , arch ? defaultArch
-
+    , variant ? defaultVariant
       # This is used to set name to the pulled image
     , finalImageName ? imageName
       # This used to set a tag to the pulled image
@@ -133,6 +141,7 @@ rec {
         --tmpdir=$TMPDIR \
         --override-os ${os} \
         --override-arch ${arch} \
+        --override-variant ${variant} \
         copy \
         --src-tls-verify=${lib.boolToString tlsVerify} \
         "$sourceURL" "docker-archive://$out:$destNameTag" \
@@ -541,6 +550,7 @@ rec {
           pure = writeText "${baseName}-config.json" (builtins.toJSON {
             inherit created config;
             architecture = defaultArch;
+            variant = defaultVariant;
             os = "linux";
           });
           impure = runCommand "${baseName}-config.json"
@@ -849,6 +859,7 @@ rec {
         baseJson = writeText "${baseName}-base.json" (builtins.toJSON {
           inherit config;
           architecture = defaultArch;
+          variant = defaultVariant;
           os = "linux";
         });
 
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index ff3934941c7b..6940dd36dacc 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -123,6 +123,17 @@ rec {
     finalImageTag = "2.2.1";
     finalImageName = "nix";
   };
+  # Same example again, but this time specify an os, an arch and a cpu variant
+  busyboxFromDockerHub = pullImage {
+    imageName = "docker.io/library/busybox";
+    imageDigest = "sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693";
+    sha256 = "sha256-9T6tP/xnZwaTH+qkbkVuXhCk+qZGE3WBY8T+Ug4qCmc=";
+    finalImageName = "docker.io/library/busybox";
+    finalImageTag = "stable-uclibc";
+    os = "linux";
+    arch ="arm";
+    variant = "v7";
+  }
 
   # 5. example of multiple contents, emacs and vi happily coexisting
   editors = buildImage {
diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index d7c63eb43a78..69d8a10da5a8 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -354,6 +354,7 @@ def main():
         image_json = {
             "created": datetime.isoformat(created),
             "architecture": conf["architecture"],
+            "variant": conf["variant"],
             "os": "linux",
             "config": overlay_base_config(from_image, conf["config"]),
             "rootfs": {
