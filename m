From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] singularity: bump vendored deps to patch CVE-2021-29136
Date: Mon, 05 Jul 2021 12:06:00 +0000
Message-ID: <129319.patch.5427e9aea81d@nixpkgs.nixlore.dev>
In-Reply-To: <129319@nixpkgs.nixlore.dev>
References: <129319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129319/commits/5427e9aea81da2e0ec017991cf534f9907867e6a
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/singularity/default.nix    | 61 +++++++++++++++++--
 1 file changed, 56 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
index 526c2242c48e..76073b647c65 100644
--- a/pkgs/applications/virtualization/singularity/default.nix
+++ b/pkgs/applications/virtualization/singularity/default.nix
@@ -1,7 +1,10 @@
 {stdenv
+, stdenvNoCC
 , removeReferencesTo
 , lib
 , fetchurl
+, fetchpatch
+, cacert
 , utillinux
 , gpgme
 , openssl
@@ -16,15 +19,63 @@
 
 with lib;
 
-buildGoPackage rec {
-  pname = "singularity";
+let
   version = "3.6.4";
 
-  src = fetchurl {
-    url = "https://github.com/hpcng/singularity/releases/download/v${version}/singularity-${version}.tar.gz";
-    sha256 = "17z7v7pjq1ibl64ir4h183sp58v2x7iv6dn6imnnhkdvss0kl8vi";
+  # Patch the singularity source by revendoring and backporting changes
+  # to support umoci v0.4.7; addresses CVE-2021-29136
+  patchedSrc = stdenvNoCC.mkDerivation {
+    name = "singularity-${version}-src";
+
+    src = fetchurl {
+      url = "https://github.com/hpcng/singularity/releases/download/v${version}/singularity-${version}.tar.gz";
+      sha256 = "17z7v7pjq1ibl64ir4h183sp58v2x7iv6dn6imnnhkdvss0kl8vi";
+    };
+
+    nativeBuildInputs = [ go cacert ];
+
+    phases = [ "unpackPhase" "patchPhase" "buildPhase" "installPhase" ];
+
+    patches = [((fetchpatch {
+      url = "https://github.com/hpcng/singularity/commit/6e59f31cb97ff59e323850aa1339a38a11358429.patch";
+      sha256 = "sha256-pypzgRr7LO589TBqhHEKZ+eP6/4w7OQQ1dBgsro47G0=";
+      includes = [ "internal/pkg/build/sources/oci_unpack.go" ];
+    }).overrideAttrs (attrs: {
+      postFetch = attrs.postFetch + ''
+        substituteInPlace $out --replace \
+          "internal/pkg/build/sources/oci_unpack.go" \
+          "internal/pkg/build/sources/oci_unpack_linux.go"
+      '';
+    }))];
+
+    buildPhase = ''
+      runHook preBuild
+      substituteInPlace go.mod --replace \
+        'github.com/opencontainers/umoci v0.4.6-0.20200622135030-30d116059d97' \
+        'github.com/opencontainers/umoci v0.4.7'
+      HOME=$TMPDIR GO111MODULE=on go mod vendor
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir $out
+      cp -r ./* $out
+      runHook postInstall
+    '';
+
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+    outputHash = "sha256-IAtFklXI6x6jKV3uNYrFsQre4iepCz/hU8Z/X9QWBoY=";
+
   };
 
+in buildGoPackage rec {
+  pname = "singularity";
+  inherit version;
+
+  src = patchedSrc;
+
   goPackagePath = "github.com/sylabs/singularity";
   goDeps = ./deps.nix;
 
