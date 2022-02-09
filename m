From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-03
Date: Wed, 09 Feb 2022 16:16:16 +0000
Message-ID: <158080.c1033936429@nixpkgs.nixlore.dev>
In-Reply-To: <158080@nixpkgs.nixlore.dev>
References: <158080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158080#issuecomment-1033936429
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping fish from 3.3.1 (July 2021) to a snapshot from fish-shell fixes the issue, test pass and nixos switches/boots into staging-next.
```
Author: Fabián Heredia Montiel <fabianhjr@protonmail.com>
Date:   Wed Feb 9 10:13:31 2022 -0600

    fish: 3.3.1 → unstable-2022-02-09

diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
index cf264f11de8..dc7e6c9b893 100644
--- a/pkgs/shells/fish/default.nix
+++ b/pkgs/shells/fish/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchFromGitHub
 , coreutils
 , which
 , gnused
@@ -133,17 +133,13 @@ let
 
   fish = stdenv.mkDerivation rec {
     pname = "fish";
-    version = "3.3.1";
-
-    src = fetchurl {
-      # There are differences between the release tarball and the tarball GitHub
-      # packages from the tag. Specifically, it comes with a file containing its
-      # version, which is used in `build_tools/git_version_gen.sh` to determine
-      # the shell's actual version (and what it displays when running `fish
-      # --version`), as well as the local documentation for all builtins (and
-      # maybe other things).
-      url = "https://github.com/fish-shell/fish-shell/releases/download/${version}/${pname}-${version}.tar.xz";
-      sha256 = "sha256-tbTuGlJpdiy76ZOkvWUH5nXkEAzpu+hCFKXusrGfrok=";
+    version = "unstable-2022-02-09";
+
+    src = fetchFromGitHub {
+      owner = "fish-shell";
+      repo = "fish-shell";
+      rev = "210e7a9cc989d18fc4b62a0328451cef39770fbc";
+      hash = "sha256-8gum2v61ZBs/SyI/K+Kpe0cyqEY1OkaZTd7WaDZu33M=";
     };
 
     # Fix FHS paths in tests
@@ -173,6 +169,9 @@ let
 
       # tests/checks/complete.fish
       sed -i 's|/bin/ls|${coreutils}/bin/ls|' tests/checks/complete.fish
+
+      # Prerelease
+      rm tests/checks/version.fish
     '' + lib.optionalString stdenv.isDarwin ''
       # Tests use pkill/pgrep which are currently not built on Darwin
       # See https://github.com/NixOS/nixpkgs/pull/103180
```
Unsure if appropriate since it is very used and low level (a shell)

There is a tracking issue for the next release: https://github.com/fish-shell/fish-shell/issues/8092
