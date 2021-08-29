From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/37] p11-kit: use meson instead of autotool
Date: Sun, 29 Aug 2021 17:59:29 +0000
Message-ID: <136107.patch.a1029f13b3a5@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/a1029f13b3a5d581a077d718b2b41bb3582247b1
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/p11-kit/default.nix | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
index 681b60e16de4..fb762f44a75c 100644
--- a/pkgs/development/libraries/p11-kit/default.nix
+++ b/pkgs/development/libraries/p11-kit/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, which
-, gettext, libffi, libiconv, libtasn1
+{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, which
+, gettext, libffi, libiconv, libtasn1, bash-completion
 }:
 
 stdenv.mkDerivation rec {
@@ -21,17 +21,15 @@ stdenv.mkDerivation rec {
   # at the same time, libtasn1 in buildInputs provides the libasn1 library
   # to link against for the target platform.
   # hence, libtasn1 is required in both native and build inputs.
-  nativeBuildInputs = [ autoreconfHook pkg-config which libtasn1 ];
+  nativeBuildInputs = [ meson ninja pkg-config which libtasn1 ];
   buildInputs = [ gettext libffi libiconv libtasn1 ];
+  propagatedBuildInputs = [ bash-completion ];
 
-  autoreconfPhase = ''
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-    "--with-trust-paths=/etc/ssl/certs/ca-certificates.crt"
+  mesonFlags = [
+    "-Dsystem_config=/etc"
+    "-Dtrust_paths=/etc/ssl/certs/ca-certificates.crt"
+    "-Dsystemd=disabled"
+    "-Dbashcompdir=${placeholder "out"}/share/bash-completion/completions"
   ];
 
   enableParallelBuilding = true;
