From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.darling: fix build on case-sensitive filesystems
Date: Sun, 24 Jan 2021 12:48:58 +0000
Message-ID: <110685.patch.3600332cc14f@nixpkgs.nixlore.dev>
In-Reply-To: <110685@nixpkgs.nixlore.dev>
References: <110685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110685/commits/3600332cc14f6d45533eaf3b889169b6236efbd4
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use upstream darlinghq/darling@ea5f07d to fix build on case-sensitive filesystems.
Also update headers in Libsystem due to path modified.

fix #91480
---
 .../Libsystem/default.nix                     |  8 ++++---
 pkgs/os-specific/darwin/darling/default.nix   | 21 +++++++------------
 2 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
index ad3f5dea9757..e40e4a5297eb 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
@@ -31,9 +31,11 @@ appleDerivation {
 
     mkdir -p $out/include/os
 
-    cp ${darling.src}/src/libc/os/activity.h $out/include/os
-    cp ${darling.src}/src/libc/os/log.h $out/include/os
-    cp ${darling.src}/src/duct/include/os/trace.h $out/include/os
+    (cd ${darling.src}/platform-include && (xargs -n1 echo | cpio -pdm --quiet $out/include) <<<"
+      os/activity.h
+      os/log.h
+      os/trace.h
+    ")
 
     cat <<EOF > $out/include/os/availability.h
     #ifndef __OS_AVAILABILITY__
diff --git a/pkgs/os-specific/darwin/darling/default.nix b/pkgs/os-specific/darwin/darling/default.nix
index ef9afafbcd36..09fbfcc52000 100644
--- a/pkgs/os-specific/darwin/darling/default.nix
+++ b/pkgs/os-specific/darwin/darling/default.nix
@@ -1,19 +1,14 @@
-{stdenv, lib, fetchzip}:
+{ lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  pname = "darling";
-  name = pname;
+  pname   = "darling";
+  version = "unstable-2020-04-26";
 
-  src = fetchzip {
-    url = "https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz";
-    sha256 = "11b51fw47nl505h63bgx5kqiyhf3glhp1q6jkpb6nqfislnzzkrf";
-    postFetch = ''
-      # Get rid of case conflict
-      mkdir $out
-      cd $out
-      tar -xzf $downloadedFile --strip-components=1
-      rm -r $out/src/libm
-    '';
+  src = fetchFromGitHub {
+    owner   = "darlinghq";
+    repo    = "darling";
+    rev     = "ea5f07d38a0d4667b4fdda42b131250e4b7c7296";
+    sha256  = "1qnp4fpnjf95pzxn51rmwadnj24llb64pb127yr2qkw35apbz00c";
   };
 
   # only packaging sandbox for now
