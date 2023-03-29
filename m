From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] releaseTools.binaryTarball: fix evaluation and usage
Date: Wed, 29 Mar 2023 18:37:05 +0000
Message-ID: <223782.patch.e174a5da1f99@nixpkgs.nixlore.dev>
In-Reply-To: <223782@nixpkgs.nixlore.dev>
References: <223782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223782/commits/e174a5da1f996985e07f38a7502585136f64fd88
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/release/binary-tarball.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/release/binary-tarball.nix b/pkgs/build-support/release/binary-tarball.nix
index 24d5b2e1cafc..15545dcf2a0a 100644
--- a/pkgs/build-support/release/binary-tarball.nix
+++ b/pkgs/build-support/release/binary-tarball.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (
     postPhases = "finalPhase";
   }
 
-  // args //
+  // (builtins.removeAttrs args ["lib" "stdenv"]) //
 
   {
     name = name + (lib.optionalString (src ? version) "-${src.version}");
@@ -67,7 +67,9 @@ stdenv.mkDerivation (
 
       # Propagate the release name of the source tarball.  This is
       # to get nice package names in channels.
-      test -n "$releaseName" && (echo "$releaseName" >> $out/nix-support/hydra-release-name)
+      if [[ -n "$releaseName" ]]; then
+        echo "$releaseName" >> $out/nix-support/hydra-release-name
+      fi
     '';
 
     meta = (if args ? meta then args.meta else {}) // {
