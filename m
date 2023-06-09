From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-lint: remove top-level attribute, rename nixpkgs-lint-community to it
Date: Fri, 09 Jun 2023 02:08:34 +0000
Message-ID: <236766.patch.000009758387@nixpkgs.nixlore.dev>
In-Reply-To: <236766@nixpkgs.nixlore.dev>
References: <236766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236766/commits/00000975838747215016dfbd62fe99ea1386f23c
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/nixpkgs-lint.nix | 24 ------------------------
 pkgs/top-level/all-packages.nix      |  4 +---
 2 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 maintainers/scripts/nixpkgs-lint.nix

diff --git a/maintainers/scripts/nixpkgs-lint.nix b/maintainers/scripts/nixpkgs-lint.nix
deleted file mode 100644
index 873905373af0..000000000000
--- a/maintainers/scripts/nixpkgs-lint.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, lib, makeWrapper, perl, perlPackages }:
-
-stdenv.mkDerivation {
-  name = "nixpkgs-lint-1";
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ perl perlPackages.XMLSimple ];
-
-  dontUnpack = true;
-  buildPhase = "true";
-
-  installPhase =
-    ''
-      mkdir -p $out/bin
-      cp ${./nixpkgs-lint.pl} $out/bin/nixpkgs-lint
-      wrapProgram $out/bin/nixpkgs-lint --set PERL5LIB $PERL5LIB
-    '';
-
-  meta = with lib; {
-    maintainers = [ maintainers.eelco ];
-    description = "A utility for Nixpkgs contributors to check Nixpkgs for common errors";
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e3a43c73b41..d9ec8106343c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -122,8 +122,6 @@ with pkgs;
 
   nix-generate-from-cpan = callPackage ../../maintainers/scripts/nix-generate-from-cpan.nix { };
 
-  nixpkgs-lint = callPackage ../../maintainers/scripts/nixpkgs-lint.nix { };
-
   common-updater-scripts = callPackage ../common-updater/scripts.nix { };
 
   genericUpdater = callPackage ../common-updater/generic-updater.nix { };
@@ -39726,7 +39724,7 @@ with pkgs;
 
   nixpkgs-hammering = callPackage ../tools/nix/nixpkgs-hammering { };
 
-  nixpkgs-lint-community = callPackage ../tools/nix/nixpkgs-lint { };
+  nixpkgs-lint = callPackage ../tools/nix/nixpkgs-lint { };
 
   rnix-hashes = callPackage ../tools/nix/rnix-hashes { };
 
