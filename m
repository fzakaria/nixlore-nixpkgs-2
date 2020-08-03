From: "jakobrs" <jakobrs100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: add hyperv driver
Date: Mon, 03 Aug 2020 09:34:19 +0000
Message-ID: <94599.patch.f8b88de23be3@nixpkgs.nixlore.dev>
In-Reply-To: <94599@nixpkgs.nixlore.dev>
References: <94599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94599/commits/f8b88de23be3b87c132658c5bd6ff730672864de
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 27f345a9c834..7706721febb9 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -8,6 +8,7 @@
 , enableXen ? false, xen ? null
 , enableIscsi ? false, openiscsi
 , enableCeph ? false, ceph
+, enableHyperv ? false, openwsman
 }:
 
 with stdenv.lib;
@@ -46,6 +47,8 @@ in stdenv.mkDerivation rec {
     openiscsi
   ] ++ optionals enableCeph [
     ceph
+  ] ++ optionals enableHyperv [
+    openwsman
   ] ++ optionals stdenv.isDarwin [
     libiconv gmp
   ];
@@ -93,6 +96,8 @@ in stdenv.mkDerivation rec {
     "--with-storage-iscsi"
   ] ++ optionals enableCeph [
     "--with-storage-rbd"
+  ] ++ optionals enableHyperv [
+    "--with-hyperv"
   ] ++ optionals stdenv.isDarwin [
     "--with-init-script=none"
   ];
