From: "cafkafk" <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortune-mod: create fortuneExtensions
Date: Tue, 04 Oct 2022 23:11:40 +0000
Message-ID: <194516.patch.2cee8a2a324d@nixpkgs.nixlore.dev>
In-Reply-To: <194516@nixpkgs.nixlore.dev>
References: <194516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194516/commits/2cee8a2a324d736913643a329c2270921f33c11a
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fortune-mod program is a true unix classic, being 43 years old,
originally released in 1979.

It has a significant cultural relevance in the unix sphere.

As such it has in it's long history had several extensions made.

This pull requests seeks to create a framework in nixpkgs for dealing
with these extensions.

What has been done:
- created most code for handling extensions
- created the blag-fortune extension (not done)

The blag-fortune extension serves only to be a demo to be an example for
other contributers as to how one would package an extension to
fortune-mod

This is still a work in progress, and I would be grateful if anyone more
experienced with the nix language would help me get this fully working.
---
 pkgs/tools/misc/fortune/default.nix           | 34 +++++++++++++++++--
 .../misc/fortune/extensions/blag-fortune.nix  | 34 +++++++++++++++++++
 .../tools/misc/fortune/extensions/default.nix |  7 ++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 75 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/misc/fortune/extensions/blag-fortune.nix
 create mode 100644 pkgs/tools/misc/fortune/extensions/default.nix

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index e82b13d12c65..556cf0642300 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -1,4 +1,29 @@
-{ lib, stdenv, fetchurl, cmake, recode, perl, withOffensive ? false }:
+{ lib, stdenv, fetchurl, pkgs, buildEnv, cmake, recode, perl, fortune, withOffensive ? false }:
+
+with lib;
+
+let
+  fortuneExtensions = import ./extensions { inherit pkgs; };
+
+  env = extensions:
+    let
+      selected = [ fortune ] ++ extensions fortuneExtensions;
+    in buildEnv {
+      name = "fortune";
+      paths = selected;
+      buildInputs = concatMap (x: x.buildInputs) selected;
+
+      postBuild = ''
+      files=$(find $out/share/fortunes -type f -exec readlink -f {} \;)
+
+      for i in $files; do
+        if ! [ "$(readlink -f "$out/share/fortunes/$(basename $i)")" = "$i" ]; then
+          ln -sf $i $out/share/fortunes/$(basename $i)
+        fi
+      done
+      '';
+    };
+in
 
 stdenv.mkDerivation rec {
   pname = "fortune-mod";
@@ -40,11 +65,16 @@ stdenv.mkDerivation rec {
     rm -f $out/share/fortunes/men-women*
   '';
 
+  passthru = {
+    extensions = fortuneExtensions;
+    withExtensions = env;
+  };
+
   meta = with lib; {
     mainProgram = "fortune";
     description = "A program that displays a pseudorandom message from a database of quotations";
     license = licenses.bsdOriginal;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ vonfry ];
+    maintainers = with maintainers; [ vonfry cafkafk ];
   };
 }
diff --git a/pkgs/tools/misc/fortune/extensions/blag-fortune.nix b/pkgs/tools/misc/fortune/extensions/blag-fortune.nix
new file mode 100644
index 000000000000..14368b52c98f
--- /dev/null
+++ b/pkgs/tools/misc/fortune/extensions/blag-fortune.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchgit, fortune }:
+
+stdenv.mkDerivation rec {
+  pname = "blag-fortune";
+  version = "2022-07-16";
+
+  # We use fetchurl instead of fetchFromGitHub because the release pack has some
+  # special files.
+  src = fetchgit {
+    url = "https://notabug.org/PangolinTurtle/BLAG-fortune.git";
+    rev = "b07fb0312f";
+    sha256 = "sha256-Fi8o+hd2frBXXfzjwiJC7/2ZjdEc8vJbB7bSh9n3Vx0=";
+  };
+
+  # NOTE: this is needed for strfile in installPhase
+  buildInputs = [ fortune ];
+
+  installPhase = ''
+  cat people/* anarchism
+  strfile anarchism
+  install -D -t $out/share/fortunes anarchism
+  install -D -t $out/share/fortunes anarchism.dat
+  '';
+
+
+  meta = with lib; {
+    mainProgram = "blag-fortune";
+    description = "Ongoing project to have English language political fortunes in BLAG";
+    homepage = "https://notabug.org/PangolinTurtle/BLAG-fortune";
+    license = licenses.publicDomain;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ cafkafk ];
+  };
+}
diff --git a/pkgs/tools/misc/fortune/extensions/default.nix b/pkgs/tools/misc/fortune/extensions/default.nix
new file mode 100644
index 000000000000..efac7ec8ba3b
--- /dev/null
+++ b/pkgs/tools/misc/fortune/extensions/default.nix
@@ -0,0 +1,7 @@
+{ pkgs, ... }:
+
+with pkgs;
+
+{
+  blag-fortune = callPackage ./blag-fortune.nix {};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a392722ce38..04ddd42ad6e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6586,6 +6586,8 @@ with pkgs;
 
   fortune = callPackage ../tools/misc/fortune { };
 
+  fortuneExtensions = recurseIntoAttrs fortune.extensions;
+
   fox = callPackage ../development/libraries/fox {
     libpng = libpng12;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
