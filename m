From: "David Reiss" <dnr@dnr.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_mount: update to add support for LUKS2
Date: Thu, 15 Oct 2020 05:47:47 +0000
Message-ID: <100552.patch.69f59900308a@nixpkgs.nixlore.dev>
In-Reply-To: <100552@nixpkgs.nixlore.dev>
References: <100552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100552/commits/69f59900308a3202191a16c50aeec24fe993c954
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for LUKS2 exists in the pam_mount git repo[1] but has not been
released yet. Ubuntu has been backporting a slightly different fix for a
while now[2]. This changes pam_mount to use git instead of the last
release.

[1] https://sourceforge.net/p/pam-mount/pam-mount/ci/d4434c05e7
[2] https://bugs.launchpad.net/ubuntu/+source/libpam-mount/+bug/1804408
---
 pkgs/os-specific/linux/pam_mount/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/pam_mount/default.nix b/pkgs/os-specific/linux/pam_mount/default.nix
index 18bc84effa06..7adcabe85fe8 100644
--- a/pkgs/os-specific/linux/pam_mount/default.nix
+++ b/pkgs/os-specific/linux/pam_mount/default.nix
@@ -1,11 +1,12 @@
-{ stdenv, fetchurl, autoconf, automake, pkgconfig, libtool, pam, libHX, libxml2, pcre, perl, openssl, cryptsetup, utillinux }:
+{ stdenv, fetchgit, autoconf, automake, pkgconfig, libtool, pam, libHX, libxml2, pcre, perl, openssl, cryptsetup, utillinux }:
 
 stdenv.mkDerivation rec {
-  name = "pam_mount-2.16";
+  name = "pam_mount-2.16-g40b6f2f";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/pam-mount/pam_mount/2.16/${name}.tar.xz";
-    sha256 = "1rvi4irb7ylsbhvx1cr6islm2xxw1a4b19q6z4a9864ndkm0f0mf";
+  src = fetchgit {
+    url    = "git://git.code.sf.net/p/pam-mount/pam-mount";
+    rev    = "40b6f2f920922ff8bbfb45d1d5dfd5a554c16f62";
+    sha256 = "01f6fdy3abld4465yqkshn1p7ja8ydglzzc48iqjw4q46hgz6rv1";
   };
 
   nativeBuildInputs = [ pkgconfig ];
