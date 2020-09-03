From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! WIP: systemd: build libudev.so "separately"
Date: Thu, 03 Sep 2020 22:00:38 +0000
Message-ID: <97051.patch.faf5c5140daa@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051/commits/faf5c5140daa6710072eac324e54425b8bef9934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the test works :-)  tests.installer.lvm.x86_64-linux
---
 pkgs/os-specific/linux/lvm2/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 3fc5e499deec..b9e3f76f6d75 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -48,8 +48,7 @@ stdenv.mkDerivation rec {
   stdenv.lib.optionals (udev != null) [
     "--enable-udev_rules"
     "--enable-udev_sync"
-    # TODO: somehow override the systemd version check?
-    #"--enable-udev-systemd-background-jobs"
+    "--enable-udev-systemd-background-jobs"
   ];
 
   preConfigure = ''
@@ -63,6 +62,15 @@ stdenv.mkDerivation rec {
 
     substituteInPlace make.tmpl.in --replace "@systemdsystemunitdir@" "$out/lib/systemd/system"
     substituteInPlace libdm/make.tmpl.in --replace "@systemdsystemunitdir@" "$out/lib/systemd/system"
+  ''
+  # Fake systemd presence; otherwise we can't --enable-udev-systemd-background-jobs
+  + stdenv.lib.optionalString (udev != null) ''
+    cat >systemd.pc <<-EOF
+      Name: systemd
+      Description: fake systemd
+      Version: ${udev.version}
+    EOF
+    PKG_CONFIG_PATH="$PKG_CONFIG_PATH:$(pwd)"
   '';
 
   postConfigure = ''
