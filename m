From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] rdma-core: add bashNonInteractive and python3 for script shebangs
Date: Sun, 13 Dec 2026 20:23:19 +0000
Message-ID: <602000.patch.b20dc2ffd0ba@nixpkgs.nixlore.dev>
In-Reply-To: <602000@nixpkgs.nixlore.dev>
References: <602000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602000/commits/b20dc2ffd0ba28a0534a50fe270a360061b3c6a9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdma-core/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
index aed3ccaec7a0..748e9e757302 100644
--- a/pkgs/by-name/rd/rdma-core/package.nix
+++ b/pkgs/by-name/rd/rdma-core/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
   gitUpdater,
   cmake,
@@ -47,8 +48,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    # Shebangs of the installed RDMA scripts and init scripts, among them
+    # srp_daemon.sh, ibhosts, ibnodes, ibrouters, ibstatus,
+    # ibswitches, dump_lfts.sh and dump_mfts.sh
+    bashNonInteractive
     libnl
     perl
+    python3 # Shebang of rdma_topo, moved to the scripts output
     udev
   ];
 
@@ -80,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "${perl}/bin/perl" "${perl}/bin/perl -I $scripts/${perl.libPrefix}"
       moveToOutput bin/$pls "$scripts"
     done
+    # Keep python3 out of the closure of out
+    moveToOutput bin/rdma_topo "$scripts"
   '';
 
   doInstallCheck = true;
