From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] crosvm: drop code for running integration tests
Date: Fri, 05 Aug 2022 12:30:38 +0000
Message-ID: <185249.patch.637b8e0d7ba7@nixpkgs.nixlore.dev>
In-Reply-To: <185249@nixpkgs.nixlore.dev>
References: <185249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185249/commits/637b8e0d7ba7c295a6b669a10004a0d344adac2c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are no longer by default as they have been extracted into their
own crate, so this code wasn't doing anything.  If we did want to run
the integration tests again, we'd have to download kernel and rootfs
binaries from Google, and that's more trouble than it's worth.
---
 pkgs/applications/virtualization/crosvm/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
index b387daf3b370..2611868a0630 100644
--- a/pkgs/applications/virtualization/crosvm/default.nix
+++ b/pkgs/applications/virtualization/crosvm/default.nix
@@ -1,7 +1,6 @@
 { stdenv, lib, rustPlatform, fetchgit
 , minijail-tools, pkg-config, wayland-scanner
 , libcap, libdrm, libepoxy, minijail, virglrenderer, wayland, wayland-protocols
-, linux
 }:
 
 let
@@ -52,10 +51,6 @@ rustPlatform.buildRustPackage rec {
     cp -v seccomp/$arch/*.bpf $out/share/policy/
   '';
 
-  CROSVM_CARGO_TEST_KERNEL_BINARY =
-    lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform)
-      "${linux}/${stdenv.hostPlatform.linux-kernel.target}";
-
   passthru.updateScript = ./update.py;
 
   meta = with lib; {
