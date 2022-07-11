From: "Further" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rrsync: fixed python3 and add braceexpand module
Date: Mon, 11 Jul 2022 17:10:02 +0000
Message-ID: <181139.patch.9d7d8c11ebc7@nixpkgs.nixlore.dev>
In-Reply-To: <181139@nixpkgs.nixlore.dev>
References: <181139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181139/commits/9d7d8c11ebc7f055b212859a17671683996129be
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/rsync/rrsync.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
index c205890f77ec..1754eab0f257 100644
--- a/pkgs/applications/networking/sync/rsync/rrsync.nix
+++ b/pkgs/applications/networking/sync/rsync/rrsync.nix
@@ -1,11 +1,13 @@
-{ lib, stdenv, fetchurl, python, rsync, fetchpatch }:
+{ lib, stdenv, fetchurl, python3, rsync, fetchpatch }:
 
 stdenv.mkDerivation {
   pname = "rrsync";
   inherit (rsync) version srcs;
 
-  buildInputs = [ rsync python ];
-
+  buildInputs = [
+    rsync
+    (python3.withPackages (pythonPackages: with pythonPackages; [ braceexpand ]))
+  ];
   # Skip configure and build phases.
   # We just want something from the support directory
   dontConfigure = true;
