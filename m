From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nix-prefetch-docker: Add test
Date: Mon, 13 Feb 2023 17:12:30 +0000
Message-ID: <216188.patch.89edc1a7ff53@nixpkgs.nixlore.dev>
In-Reply-To: <216188@nixpkgs.nixlore.dev>
References: <216188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216188/commits/89edc1a7ff5329cb8105a8977a4196c8fc18b501
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having an extra docker fetcher is weird, but necessary for the test.
My apologies.
---
 pkgs/build-support/docker/nix-prefetch-docker | 24 +++++++---
 .../docker/nix-prefetch-docker.nix            | 16 +++++--
 .../docker/test/busybox-1.36.0.json           |  7 +++
 .../docker/test/fetchDocker-tests.nix         | 10 ++++
 .../build-support/docker/test/fetchDocker.nix | 48 +++++++++++++++++++
 5 files changed, 96 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/build-support/docker/test/busybox-1.36.0.json
 create mode 100644 pkgs/build-support/docker/test/fetchDocker-tests.nix
 create mode 100644 pkgs/build-support/docker/test/fetchDocker.nix

diff --git a/pkgs/build-support/docker/nix-prefetch-docker b/pkgs/build-support/docker/nix-prefetch-docker
index b8962f52ff4b..a07eb9e6130f 100755
--- a/pkgs/build-support/docker/nix-prefetch-docker
+++ b/pkgs/build-support/docker/nix-prefetch-docker
@@ -126,21 +126,30 @@ fi
 sourceUrl="docker://$imageName@$imageDigest"
 
 tmpPath="$(mktemp -d "${TMPDIR:-/tmp}/skopeo-copy-tmp-XXXXXXXX")"
-trap "rm -rf \"$tmpPath\"" EXIT
 
-tmpFile="$tmpPath/$(get_name $finalImageName $finalImageTag)"
+if [[ -z "${IS_FETCHER:-}" ]]; then
+    # prefetcher
+    trap "rm -rf \"$tmpPath\"" EXIT
+    outFile="$tmpPath/$(get_name $finalImageName $finalImageTag)"
+else
+    # fetcher
+    outFile="$out"
+fi
 
 if test -z "$QUIET"; then
-    skopeo copy "$sourceUrl" "docker-archive://$tmpFile:$finalImageName:$finalImageTag" >&2
+    skopeo copy "$sourceUrl" "docker-archive://$outFile:$finalImageName:$finalImageTag" >&2
 else
-    skopeo copy "$sourceUrl" "docker-archive://$tmpFile:$finalImageName:$finalImageTag" > /dev/null
+    skopeo copy "$sourceUrl" "docker-archive://$outFile:$finalImageName:$finalImageTag" > /dev/null
 fi
 
+if [[ -z "${IS_FETCHER:-}" ]]; then
+# prefetcher
+
 # Compute the hash.
-imageHash=$(nix-hash --flat --type $hashType --base32 "$tmpFile")
+imageHash=$(nix-hash --flat --type $hashType --base32 "$outFile")
 
 # Add the downloaded file to Nix store.
-finalPath=$(nix-store --add-fixed "$hashType" "$tmpFile")
+finalPath=$(nix-store --add-fixed "$hashType" "$outFile")
 
 if test -z "$QUIET"; then
     echo "-> ImageName: $imageName" >&2
@@ -175,3 +184,6 @@ cat <<EOF
 EOF
 
 fi
+
+# end if prefetcher
+fi
diff --git a/pkgs/build-support/docker/nix-prefetch-docker.nix b/pkgs/build-support/docker/nix-prefetch-docker.nix
index 61e917461ed9..dc231d200b3c 100644
--- a/pkgs/build-support/docker/nix-prefetch-docker.nix
+++ b/pkgs/build-support/docker/nix-prefetch-docker.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, makeWrapper, nix, skopeo, jq }:
+{ lib, callPackage, stdenv, makeWrapper, nix, skopeo, jq }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   name = "nix-prefetch-docker";
 
   nativeBuildInputs = [ makeWrapper ];
@@ -16,9 +16,19 @@ stdenv.mkDerivation {
 
   preferLocalBuild = true;
 
+  passthru = {
+    fetch = callPackage ./test/fetchDocker.nix {
+      nix-prefetch-docker = finalAttrs.finalPackage;
+    };
+    tests = callPackage ./test/fetchDocker-tests.nix {
+      nix-prefetch-docker = finalAttrs.finalPackage;
+      fetchDocker = finalAttrs.finalPackage.fetch;
+    };
+  };
+
   meta = with lib; {
     description = "Script used to obtain source hashes for dockerTools.pullImage";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.unix;
   };
-}
+})
diff --git a/pkgs/build-support/docker/test/busybox-1.36.0.json b/pkgs/build-support/docker/test/busybox-1.36.0.json
new file mode 100644
index 000000000000..11f621125f1e
--- /dev/null
+++ b/pkgs/build-support/docker/test/busybox-1.36.0.json
@@ -0,0 +1,7 @@
+{
+  "imageName": "busybox",
+  "imageDigest": "sha256:7b3ccabffc97de872a30dfd234fd972a66d247c8cfc69b0550f276481852627c",
+  "sha256": "0p1h0gq1s8fv7pjbg48vj0n68nc7r4p03z7rar1im014q9c5nsi4",
+  "finalImageName": "busybox",
+  "finalImageTag": "1.36.0"
+}
diff --git a/pkgs/build-support/docker/test/fetchDocker-tests.nix b/pkgs/build-support/docker/test/fetchDocker-tests.nix
new file mode 100644
index 000000000000..e1774f7b355c
--- /dev/null
+++ b/pkgs/build-support/docker/test/fetchDocker-tests.nix
@@ -0,0 +1,10 @@
+{ lib, fetchDocker, runCommand, nix-prefetch-docker, testers }:
+
+lib.recurseIntoAttrs {
+
+  busybox = testers.invalidateFetcherByDrvHash fetchDocker (lib.importJSON ./busybox-1.36.0.json // {
+    name = "busybox";
+    arch = "amd64";
+  });
+
+}
diff --git a/pkgs/build-support/docker/test/fetchDocker.nix b/pkgs/build-support/docker/test/fetchDocker.nix
new file mode 100644
index 000000000000..dd3c47b81f6e
--- /dev/null
+++ b/pkgs/build-support/docker/test/fetchDocker.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  nix-prefetch-docker,
+  stdenvNoCC,
+  cacert,
+}:
+
+/*
+
+                              NOTE
+
+  This fetcher was written in order to test nix-prefetch-docker.
+  We may "rebase" the existing fetchgithub onto nix-prefetch-docker,
+  or call it fetchDocker (camelCase), and migrate users over to it.
+  Doing so has the benefit that it more closely follows the architecture of
+  some other fetchers: calling the prefetch script in the actual fetcher.
+  Until then, the purpose of this function is to test nix-prefetch-docker.
+
+*/
+args@{ name, hash ? "", sha256 ? "", os ? "linux", arch, imageName, imageTag ? finalImageTag, imageDigest, finalImageName ? imageName, finalImageTag ? imageTag }:
+
+assert args?imageTag || args?finalImageTag;
+assert args?imageName || args?finalImageName;
+
+stdenvNoCC.mkDerivation {
+  inherit name;
+  outputHashAlgo = if hash != "" then null else "sha256";
+  outputHashMode = "flat";
+  outputHash = if hash != "" then
+    hash
+  else if sha256 != "" then
+    sha256
+  else
+    lib.fakeSha256;
+  nativeBuildInputs = [ nix-prefetch-docker cacert ];
+  __structuredAttrs = true;
+  buildCommand = ''
+    export IS_FETCHER=1
+    nix-prefetch-docker ${lib.cli.toGNUCommandLineShell {} {
+      inherit os arch;
+      image-name = imageName;
+      image-tag = imageTag;
+      image-digest = imageDigest;
+      final-image-name = finalImageName;
+      final-image-tag = finalImageTag;
+    }}
+  '';
+}
