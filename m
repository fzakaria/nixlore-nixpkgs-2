From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] proxmox-backup-client: add passthru.tests.version
Date: Thu, 29 Jun 2023 16:01:13 +0000
Message-ID: <240559.patch.80e58241b3fa@nixpkgs.nixlore.dev>
In-Reply-To: <240559@nixpkgs.nixlore.dev>
References: <240559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240559/commits/80e58241b3fa9ff9de9945fb0eb36d836a2c41b0
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 .../backup/proxmox-backup-client/default.nix  | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/backup/proxmox-backup-client/default.nix b/pkgs/applications/backup/proxmox-backup-client/default.nix
index 0b77fbf2eca7..3c737f8044b0 100644
--- a/pkgs/applications/backup/proxmox-backup-client/default.nix
+++ b/pkgs/applications/backup/proxmox-backup-client/default.nix
@@ -1,6 +1,19 @@
-{
-  lib, fetchgit, rustPlatform, pkg-config, openssl, fuse3, libuuid,
-  acl, libxcrypt, git, installShellFiles, sphinx, stdenv, fetchpatch
+{ lib,
+  fetchgit,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  fuse3,
+  libuuid,
+  acl,
+  libxcrypt,
+  git,
+  installShellFiles,
+  sphinx,
+  stdenv,
+  fetchpatch,
+  testers,
+  proxmox-backup-client,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -92,6 +105,11 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ git pkg-config rustPlatform.bindgenHook installShellFiles sphinx ];
   buildInputs = [ openssl fuse3 libuuid acl libxcrypt ];
 
+  passthru.tests.version = testers.testVersion {
+    package = proxmox-backup-client;
+    command = "${pname} version";
+  };
+
   meta = with lib; {
     description = "The command line client for Proxmox Backup Server";
     homepage = "https://pbs.proxmox.com/docs/backup-client.html";
