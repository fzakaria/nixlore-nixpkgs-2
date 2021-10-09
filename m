From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] ekam: Address review comments from @Artturin
Date: Sat, 09 Oct 2021 02:44:48 +0000
Message-ID: <141064.patch.b31d6e6f9ae7@nixpkgs.nixlore.dev>
In-Reply-To: <141064@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064/commits/b31d6e6f9ae7778941d1a419eafdfcbae5361562
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/ekam/builder.sh      | 34 -----------------
 .../tools/build-managers/ekam/default.nix     | 37 +++++++++++++++++--
 2 files changed, 33 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/ekam/builder.sh

diff --git a/pkgs/development/tools/build-managers/ekam/builder.sh b/pkgs/development/tools/build-managers/ekam/builder.sh
deleted file mode 100644
index 2c975ecd9cc8..000000000000
--- a/pkgs/development/tools/build-managers/ekam/builder.sh
+++ /dev/null
@@ -1,34 +0,0 @@
-#!/usr/bin/env bash
-
-set -euo pipefail
-
-. "$stdenv/setup"
-
-cp -r "$src" ekam
-chmod -R u+w ekam
-cd ekam
-mkdir -p deps
-
-# A single capnproto test file expects to be able to write to
-# /var/tmp.  We change it to use /tmp because /var is not available
-# under nix-build.
-cp -r "$capnprotoSrc" deps/capnproto
-chmod -R u+w deps/capnproto/c++/src/kj
-substituteInPlace deps/capnproto/c++/src/kj/filesystem-disk-test.c++ \
-  --replace "/var/tmp" "/tmp"
-
-# NIX_ENFORCE_PURITY prevents ld from linking against anything outside
-# of the nix store -- but ekam builds capnp locally and links against it,
-# so that causes the build to fail. So, we turn this off.
-#
-# See: https://nixos.wiki/wiki/Development_environment_with_nix-shell#Troubleshooting
-unset NIX_ENFORCE_PURITY
-
-make
-mkdir $out
-cp -r bin $out
-
-# Remove capnproto tools; there's a separate nix package for that.
-rm $out/bin/capnp*
-# Don't distribute ekam-bootstrap, which is not needed outside this build.
-rm $out/bin/ekam-bootstrap
diff --git a/pkgs/development/tools/build-managers/ekam/default.nix b/pkgs/development/tools/build-managers/ekam/default.nix
index 8866cd69ab7e..83584e25d646 100644
--- a/pkgs/development/tools/build-managers/ekam/default.nix
+++ b/pkgs/development/tools/build-managers/ekam/default.nix
@@ -9,15 +9,44 @@ stdenv.mkDerivation {
     rev = "77c338f8bd8f4a2ce1e6199b2a52363f1fccf388";
     sha256 = "0q4bizlb1ykzdp4ca0kld6xm5ml9q866xrj3ijffcnyiyqr51qr8";
   };
-  builder = ./builder.sh;
 
-  # The capnproto *source* is required to build ekam, so we make it
-  # visible as an environment variable in the builder.
+  # The capnproto *source* is required to build ekam.
   # https://github.com/capnproto/ekam/issues/5
   #
   # Specifically, the git version of the source is required, as
   # capnproto release tarballs do not include ekam rule files.
-  capnprotoSrc = capnproto.src;
+  postUnpack = ''
+    mkdir -p $sourceRoot/deps
+    cp -r ${capnproto.src} $sourceRoot/deps/capnproto
+  '';
+
+  postPatch = ''
+    # A single capnproto test file expects to be able to write to
+    # /var/tmp.  We change it to use /tmp because /var is not available
+    # under nix-build.
+    substituteInPlace deps/capnproto/c++/src/kj/filesystem-disk-test.c++ \
+      --replace "/var/tmp" "/tmp"
+  '';
+
+  # NIX_ENFORCE_PURITY prevents ld from linking against anything outside
+  # of the nix store -- but ekam builds capnp locally and links against it,
+  # so that causes the build to fail. So, we turn this off.
+  #
+  # See: https://nixos.wiki/wiki/Development_environment_with_nix-shell#Troubleshooting
+  buildPhase = ''
+    unset NIX_ENFORCE_PURITY
+    make
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp -r bin $out
+
+    # Remove capnproto tools; there's a separate nix package for that.
+    rm $out/bin/capnp*
+    # Don't distribute ekam-bootstrap, which is not needed outside this build.
+    rm $out/bin/ekam-bootstrap
+  '';
 
   meta = with lib; {
     description = ''Build system ("make" in reverse)'';
