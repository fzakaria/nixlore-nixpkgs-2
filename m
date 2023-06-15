From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] minimal-bootstrap: delete make-bootstrap-sources.nix (unnecessary)
Date: Thu, 15 Jun 2023 04:24:16 +0000
Message-ID: <237863.patch.034df06e1396@nixpkgs.nixlore.dev>
In-Reply-To: <237863@nixpkgs.nixlore.dev>
References: <237863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237863/commits/034df06e13968aafa9c9464673c74f12f0aa96d2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stage0-posix/make-bootstrap-sources.nix   | 46 -------------------
 1 file changed, 46 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
deleted file mode 100644
index fec03f370bc3..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-# Packaged resources required for the first bootstrapping stage.
-# Contains source code and 256-byte hex0 binary seed.
-#
-# We don't have access to utilities such as fetchgit and fetchzip since this
-# is this is part of the bootstrap process and would introduce a circular
-# dependency. The only tool we have to fetch source trees is `import <nix/fetchurl.nix>`
-# with the unpack option, taking a NAR file as input. This requires source
-# tarballs to be repackaged.
-#
-# To build:
-#
-#   nix-build pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
-#   => ./result/stage0-posix-$version-$rev-source.nar.xz
-#
-
-{ pkgs ? import ../../../../.. {} }:
-let
-  inherit (pkgs) callPackage runCommand fetchFromGitHub nix xz;
-
-  inherit (import ./bootstrap-sources.nix) name rev;
-
-  src = fetchFromGitHub {
-    owner = "oriansj";
-    repo = "stage0-posix";
-    inherit rev;
-    sha256 = "sha256-ZRG0k49MxL1UTZhuMTvPoEprdSpJRNVy8QhLE6k+etg=";
-    fetchSubmodules = true;
-    postFetch = ''
-      # Remove vendored/duplicate M2libc's
-      echo "Removing duplicate M2libc"
-      rm -rf \
-        $out/M2-Mesoplanet/M2libc \
-        $out/M2-Planet/M2libc \
-        $out/mescc-tools/M2libc \
-        $out/mescc-tools-extra/M2libc
-    '';
-  };
-in
-runCommand name {
-  nativeBuildInputs = [ nix xz ];
-
-  passthru = { inherit src; };
-} ''
-  mkdir $out
-  nix-store --dump ${src} | xz -c > "$out/${name}.nar.xz"
-''
