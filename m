From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] p11-kit: use meson instead of autotool
Date: Tue, 23 Nov 2021 18:52:24 +0000
Message-ID: <147171.patch.9b1443b3e660@nixpkgs.nixlore.dev>
In-Reply-To: <147171@nixpkgs.nixlore.dev>
References: <147171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147171/commits/9b1443b3e6605ecb3e8634764e71e40afcab4af8
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/p11-kit/default.nix | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
index 4ddc01ee6b2b..fb762f44a75c 100644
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
-    "--with-trust-paths=/etc/ssl/trust-source:/etc/ssl/certs/ca-certificates.crt"
+  mesonFlags = [
+    "-Dsystem_config=/etc"
+    "-Dtrust_paths=/etc/ssl/certs/ca-certificates.crt"
+    "-Dsystemd=disabled"
+    "-Dbashcompdir=${placeholder "out"}/share/bash-completion/completions"
   ];
 
   enableParallelBuilding = true;
