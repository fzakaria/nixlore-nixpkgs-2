From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-broker: 29 -> 30
Date: Fri, 13 May 2022 10:03:46 +0000
Message-ID: <172845.patch.dbf5bba0bee3@nixpkgs.nixlore.dev>
In-Reply-To: <172845@nixpkgs.nixlore.dev>
References: <172845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172845/commits/dbf5bba0bee33b289eb86e10254a7cab9fc6c694
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use the release tarball now, since upstream switched from git
submodules to meson subprojects. The release tarballs contain the
fetched subprojects.
---
 pkgs/os-specific/linux/dbus-broker/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/dbus-broker/default.nix b/pkgs/os-specific/linux/dbus-broker/default.nix
index b7e0a6b61586..408d9875c125 100644
--- a/pkgs/os-specific/linux/dbus-broker/default.nix
+++ b/pkgs/os-specific/linux/dbus-broker/default.nix
@@ -1,16 +1,13 @@
-{ lib, stdenv, fetchFromGitHub, docutils, meson, ninja, pkg-config
+{ lib, stdenv, fetchzip, docutils, meson, ninja, pkg-config
 , dbus, linuxHeaders, systemd }:
 
 stdenv.mkDerivation rec {
   pname = "dbus-broker";
-  version = "29";
-
-  src = fetchFromGitHub {
-    owner  = "bus1";
-    repo   = "dbus-broker";
-    rev    = "v${version}";
-    sha256 = "1abbi8c0mgdqjidlp2wnmy0a88xv173hq88sh5m966c5r1h6alkq";
-    fetchSubmodules = true;
+  version = "30";
+
+  src = fetchzip {
+    url = "https://github.com/bus1/dbus-broker/releases/download/v${version}/dbus-broker-${version}.tar.xz";
+    sha256 = "1bgn90kprcmx7pr4fc2g9v9vsz73x35c3x0vipirq5gcrcy97pmd";
   };
 
   nativeBuildInputs = [ docutils meson ninja pkg-config ];
