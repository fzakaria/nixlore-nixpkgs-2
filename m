From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swapspace: patch paths to binaries and install systemd unit file
Date: Fri, 07 Apr 2023 22:57:42 +0000
Message-ID: <225238.patch.82dd065f7ab6@nixpkgs.nixlore.dev>
In-Reply-To: <225238@nixpkgs.nixlore.dev>
References: <225238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225238/commits/82dd065f7ab665f3cda63bbe9d7c0d308b649d93
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be useful when creating a NixOS module for this program.
---
 pkgs/tools/admin/swapspace/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/swapspace/default.nix b/pkgs/tools/admin/swapspace/default.nix
index 4d961a810a40..49737edf8bf1 100644
--- a/pkgs/tools/admin/swapspace/default.nix
+++ b/pkgs/tools/admin/swapspace/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, installShellFiles }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, installShellFiles, util-linux }:
 
 stdenv.mkDerivation rec {
   pname = "swapspace";
@@ -16,8 +16,23 @@ stdenv.mkDerivation rec {
     installShellFiles
   ];
 
+  postPatch = ''
+    substituteInPlace 'swapspace.service' \
+      --replace '/usr/local/sbin/' "$out/bin/"
+    substituteInPlace 'src/support.c' \
+      --replace '/sbin/swapon' '${lib.getBin util-linux}/bin/swapon' \
+      --replace '/sbin/swapoff' '${lib.getBin util-linux}/bin/swapoff'
+    substituteInPlace 'src/swaps.c' \
+      --replace 'mkswap' '${lib.getBin util-linux}/bin/mkswap'
+
+    # Don't create empty directory $out/var/lib/swapspace
+    substituteInPlace 'Makefile.am' \
+      --replace 'install-data-local:' 'do-not-execute:'
+  '';
+
   postInstall = ''
     installManPage doc/swapspace.8
+    install --mode=444 -D 'swapspace.service' "$out/etc/systemd/system/swapspace.service"
   '';
 
   meta = with lib; {
