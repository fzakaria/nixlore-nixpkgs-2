From: "Josh Robson Chase" <josh@robsonchase.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linux: Hack around pam's current lack of pkg-config
Date: Sun, 05 Dec 2021 17:23:58 +0000
Message-ID: <148738.patch.fa3d9d517746@nixpkgs.nixlore.dev>
In-Reply-To: <148738@nixpkgs.nixlore.dev>
References: <148738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148738/commits/fa3d9d517746203293cc837c659c5da852ce90af
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the addition of audit to pam's buildInputs, it now has a transitive
dependency on it. This causes packages that attempt to statically link
pam to fail with missing audit symbol errors. Support for pkg-config is
in the next version of pam, but util-linux will also need to be updated
upstream to actually use pkg-config to find pam. Until then, this gets
it compiling statically again.
---
 pkgs/os-specific/linux/util-linux/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index 0818d7bde794..2d12e9781e00 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, zlib, shadow, libcap_ng
-, ncurses ? null, pam, systemd ? null
+, ncurses ? null, pam, audit, systemd ? null
 , nlsSupport ? true
 }:
 
@@ -48,6 +48,13 @@ stdenv.mkDerivation rec {
        "scanf_cv_type_modifier=ms"
   ;
 
+  # TODO: This is a hack until two things happen:
+  #         1. pam exposes its transitive dependencies via pkg-config
+  #         2. util-linux uses pkg-config to find pam
+  #       Once both of those happen, this (and all other references to audit)
+  #       can be removed.
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isStatic "-laudit";
+
   makeFlags = [
     "usrbin_execdir=${placeholder "bin"}/bin"
     "usrlib_execdir=${placeholder "lib"}/lib"
@@ -57,7 +64,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs =
     [ zlib pam libcap_ng ]
-    ++ lib.filter (p: p != null) [ ncurses systemd ];
+    ++ lib.filter (p: p != null) [ ncurses systemd ]
+    ++ lib.optional stdenv.hostPlatform.isStatic audit;
 
   doCheck = false; # "For development purpose only. Don't execute on production system!"
 
