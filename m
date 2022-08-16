From: "Alexo" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] dockerTools: update system specific flags/args
Date: Tue, 16 Aug 2022 14:49:14 +0000
Message-ID: <186975.patch.93dbd8fb2a8a@nixpkgs.nixlore.dev>
In-Reply-To: <186975@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975/commits/93dbd8fb2a8ac0e59bf558ef3560288827eb6ac8
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dockerTools: set os to linux only

dockerTools: remove unused import

dockerTools: remove deprecated parameters in an example

dockerTools: fix typo error
---
 doc/builders/images/dockertools.section.md    |  9 +-----
 pkgs/build-support/docker/default.nix         | 28 ++++++++++++-------
 pkgs/build-support/docker/examples.nix        |  8 ++----
 .../docker/stream_layered_image.py            |  2 +-
 4 files changed, 22 insertions(+), 25 deletions(-)

diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
index 4f3de325faba..feb117dc4c3e 100644
--- a/doc/builders/images/dockertools.section.md
+++ b/doc/builders/images/dockertools.section.md
@@ -244,9 +244,6 @@ pullImage {
   # optional parameters
   finalImageName = "docker.io/library/busybox";
   finalImageTag = "stable-uclibc";
-  os = "linux";
-  arch = "arm";
-  variant = "v7";
   tlsVerify = true;
 }
 ```
@@ -261,11 +258,7 @@ pullImage {
 
 - `sha256` is the checksum of the whole fetched image. This argument is required.
 
-- `os`, if specified, is the operating system of the fetched image. By default it's `linux`.
-
-- `arch`, if specified, is the cpu architecture of the fetched image. By default it's the host machine cpu architecture.
-
-- `variant`, if specified, is the cpu architecture variant of the fetched image. By default it's null
+The host information (arch and cpu variant if available) will be used to fetch the correct image. The target os is set to `linux` by default and can't be changed to another os.
 
 `nix-prefetch-docker` command can be used to get required image parameters:
 
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 9a88340e3cc5..bcff8740c451 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -23,7 +23,6 @@
 , shadow
 , skopeo
 , storeDir ? builtins.storeDir
-, stdenv
 , substituteAll
 , symlinkJoin
 , tarsum
@@ -36,6 +35,9 @@
 , writePython3
 }:
 
+# Prevent infinite recursion error to happen with pkgs.pkgsCross.[ARCH]-darwin
+assert go.GOOS == "darwin" -> throw "can't build container image for `darwin` with `dockerTools`";
+
 let
   inherit (lib)
     optionals
@@ -78,10 +80,10 @@ let
 
   # Add ARM variant support (e.g. v8, v7...)
   defaultVariant =
-    if stdenv.hostPlatform.parsed.cpu.version != null then
-      "v${stdenv.hostPlatform.parsed.cpu.version}"
+    if go.GOARM != "" then
+      "v${go.GOARM}"
     else
-      "";
+      null;
 
 in
 rec {
@@ -107,9 +109,6 @@ rec {
       # see doc/functions.xml
     , imageDigest
     , sha256
-    , os ? "linux"
-    , arch ? defaultArch
-    , variant ? defaultVariant
       # This is used to set name to the pulled image
     , finalImageName ? imageName
       # This used to set a tag to the pulled image
@@ -118,8 +117,17 @@ rec {
     , tlsVerify ? true
 
     , name ? fixName "docker-image-${finalImageName}-${finalImageTag}.tar"
+
+    # These parameters are no longer needed
+    , os ? null
+    , arch ? null
+    , variant ? null
     }:
 
+    assert os != null -> throw "`os` parameter is no longer needed by `pullImage` function";
+    assert arch != null -> throw "`arch` parameter is no longer needed by `pullImage` function";
+    assert variant != null -> throw "`variant` parameter is no longer needed by `pullImage` function";
+
     runCommand name
       {
         inherit imageDigest;
@@ -139,9 +147,9 @@ rec {
       skopeo \
         --insecure-policy \
         --tmpdir=$TMPDIR \
-        --override-os ${os} \
-        --override-arch ${arch} \
-        --override-variant ${variant} \
+        --override-os "linux" \
+        --override-arch ${defaultArch} \
+        ${optionalString (defaultVariant != null) "--override-variant ${defaultVariant}"} \
         copy \
         --src-tls-verify=${lib.boolToString tlsVerify} \
         "$sourceURL" "docker-archive://$out:$destNameTag" \
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 6940dd36dacc..a079930bd02e 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -124,17 +124,13 @@ rec {
     finalImageName = "nix";
   };
   # Same example again, but this time specify an os, an arch and a cpu variant
-  busyboxFromDockerHub = pullImage {
+  busyboxFromDockerHub = pkgsCross.armv7l-hf-multiplatform.dockerTools.pullImage {
     imageName = "docker.io/library/busybox";
     imageDigest = "sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693";
     sha256 = "sha256-9T6tP/xnZwaTH+qkbkVuXhCk+qZGE3WBY8T+Ug4qCmc=";
     finalImageName = "docker.io/library/busybox";
     finalImageTag = "stable-uclibc";
-    os = "linux";
-    arch ="arm";
-    variant = "v7";
-  }
-
+  };
   # 5. example of multiple contents, emacs and vi happily coexisting
   editors = buildImage {
     name = "editors";
diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index 69d8a10da5a8..aba5aab491b9 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -355,7 +355,7 @@ def main():
             "created": datetime.isoformat(created),
             "architecture": conf["architecture"],
             "variant": conf["variant"],
-            "os": "linux",
+            "os": conf["os"],
             "config": overlay_base_config(from_image, conf["config"]),
             "rootfs": {
                 "diff_ids": [f"sha256:{layer.checksum}" for layer in layers],
