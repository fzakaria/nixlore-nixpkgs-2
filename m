From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] ekam: init at 2021-09-18
Date: Sat, 09 Oct 2021 02:44:46 +0000
Message-ID: <141064.patch.ac5d6d9e028a@nixpkgs.nixlore.dev>
In-Reply-To: <141064@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064/commits/ac5d6d9e028a2d1374793ce97d1e1ef19a9b4e15
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially addresses #79204 and is based on work at
https://github.com/zenhack/ekam-nix

The capnproto source is required to build ekam.  Specifically,
the capnproto git repository is required, as ekam rule files
are not included in capnproto source tarballs.  So, this commit
modifies the capnproto nix expression to fetch source from GitHub
instead of using a release tarball.  This should not impact
the capnproto expression in any adverse way.

Co-authored-by: Ian Denhardt <ian@zenhack.net>
---
 .../libraries/capnproto/default.nix           | 14 +++++---
 .../tools/build-managers/ekam/builder.sh      | 33 +++++++++++++++++++
 .../tools/build-managers/ekam/default.nix     | 30 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 75 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/ekam/builder.sh
 create mode 100644 pkgs/development/tools/build-managers/ekam/default.nix

diff --git a/pkgs/development/libraries/capnproto/default.nix b/pkgs/development/libraries/capnproto/default.nix
index 713a49dbaa6c..0228f9a0efa7 100644
--- a/pkgs/development/libraries/capnproto/default.nix
+++ b/pkgs/development/libraries/capnproto/default.nix
@@ -1,12 +1,18 @@
-{ lib, stdenv, fetchurl, capnproto, cmake }:
+{ lib, stdenv, fetchFromGitHub, capnproto, cmake }:
 
 stdenv.mkDerivation rec {
   pname = "capnproto";
   version = "0.9.0";
 
-  src = fetchurl {
-    url = "https://capnproto.org/capnproto-c++-${version}.tar.gz";
-    sha256 = "sha256-soBUp6K/6kK/w5LI0AljDZTXLozoaiOtbxi15yV0Bk8=";
+  # We fetch from GitHub, rather than use a release tarball, so that
+  # ekam (pkgs/development/tools/build-managers/ekam/default.nix) will
+  # build successfully.  Building ekam requires certain ekam rule
+  # files that are in capnproto.git but are not in release tarballs.
+  src = fetchFromGitHub {
+    owner = "capnproto";
+    repo = "capnproto";
+    rev = "v${version}";
+    sha256 = "038i40apywn8sg95kwld4mg9p9m08izcw5xj7mwkmshycmqw65na";
   };
 
   nativeBuildInputs = [ cmake ]
diff --git a/pkgs/development/tools/build-managers/ekam/builder.sh b/pkgs/development/tools/build-managers/ekam/builder.sh
new file mode 100644
index 000000000000..0643b8264c7a
--- /dev/null
+++ b/pkgs/development/tools/build-managers/ekam/builder.sh
@@ -0,0 +1,33 @@
+#!/usr/bin/env bash
+
+set -euo pipefail
+
+. "$stdenv/setup"
+
+cp -r "$src" ekam
+chmod -R u+w ekam
+cd ekam
+mkdir -p deps
+
+# A single capnproto test file expects to be able to write to
+# /var/tmp.  We change it to use /tmp because /var is not available
+# under nix-build.
+cp -r "$capnprotoSrc" deps/capnproto
+chmod -R u+w deps/capnproto/c++/src/kj
+sed -i 's|/var/tmp|/tmp|g' deps/capnproto/c++/src/kj/filesystem-disk-test.c++
+
+# NIX_ENFORCE_PURITY prevents ld from linking against anything outside
+# of the nix store -- but ekam builds capnp locally and links against it,
+# so that causes the build to fail. So, we turn this off.
+#
+# See: https://nixos.wiki/wiki/Development_environment_with_nix-shell#Troubleshooting
+unset NIX_ENFORCE_PURITY
+
+make
+mkdir $out
+cp -r bin $out
+
+# Remove capnproto tools; there's a separate nix package for that.
+rm $out/bin/capnp*
+# Don't distribute ekam-bootstrap, which is not needed outside this build.
+rm $out/bin/ekam-bootstrap
diff --git a/pkgs/development/tools/build-managers/ekam/default.nix b/pkgs/development/tools/build-managers/ekam/default.nix
new file mode 100644
index 000000000000..8866cd69ab7e
--- /dev/null
+++ b/pkgs/development/tools/build-managers/ekam/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, capnproto }:
+
+stdenv.mkDerivation {
+  pname = "ekam";
+  version = "2021-09-18";
+  src = fetchFromGitHub {
+    owner = "capnproto";
+    repo = "ekam";
+    rev = "77c338f8bd8f4a2ce1e6199b2a52363f1fccf388";
+    sha256 = "0q4bizlb1ykzdp4ca0kld6xm5ml9q866xrj3ijffcnyiyqr51qr8";
+  };
+  builder = ./builder.sh;
+
+  # The capnproto *source* is required to build ekam, so we make it
+  # visible as an environment variable in the builder.
+  # https://github.com/capnproto/ekam/issues/5
+  #
+  # Specifically, the git version of the source is required, as
+  # capnproto release tarballs do not include ekam rule files.
+  capnprotoSrc = capnproto.src;
+
+  meta = with lib; {
+    description = ''Build system ("make" in reverse)'';
+    longDescription = ''Ekam ("make" spelled backwards) is a build system which automatically figures out what to build and how to build it purely based on the source code. No separate "makefile" is needed.'';
+    homepage = "https://github.com/capnproto/ekam";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.garrison ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92cf9ef215f8..eff2ef59e810 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2730,6 +2730,8 @@ with pkgs;
 
   eggdrop = callPackage ../tools/networking/eggdrop { };
 
+  ekam = callPackage ../development/tools/build-managers/ekam { };
+
   eksctl = callPackage ../tools/admin/eksctl { };
 
   electronplayer = callPackage ../applications/video/electronplayer/electronplayer.nix { };
