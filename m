From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/lisp: Add clarification about arguments to buildASDFSystem
Date: Tue, 23 May 2023 20:29:21 +0000
Message-ID: <233672.patch.3a8d2cac7520@nixpkgs.nixlore.dev>
In-Reply-To: <233672@nixpkgs.nixlore.dev>
References: <233672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233672/commits/3a8d2cac7520fd9c26a936f70440fc74ccea3281
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/lisp.section.md | 22 +++++++++++++++-------
 pkgs/development/lisp-modules/nix-cl.nix |  4 ++++
 2 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
index 3c408eaa09da..350f1903eb62 100644
--- a/doc/languages-frameworks/lisp.section.md
+++ b/doc/languages-frameworks/lisp.section.md
@@ -142,17 +142,25 @@ In that file, use the `build-asdf-system` function, which is a wrapper around
 as `build-with-compile-into-pwd` for systems which create files during
 compilation.
 
-The `build-asdf-system` function is documented with comments in
-`nix-cl.nix`. Also, `packages.nix` is full of examples of how to use it.
+`build-asdf-system` takes the following arguments:
+
+- `pname`: The package name
+- `version`: The package version
+- `src`: The package source
+- `patches`: The patches to apply
+- `nativeLibs`: Native libraries, will be appended to the library path
+- `javaLibs`: Java libraries for ABCL, will be appended to the class path
+- `lispLibs`: Lisp dependencies (built with `build-asdf-system`)
+- `systems`: List of ASDF system to compile
+
+Also, `packages.nix` is full of examples of how to use it.
 
 ## Defining packages manually outside Nixpkgs {#lisp-defining-packages-outside}
 
 Lisp derivations (`abcl`, `sbcl` etc.) also export the `buildASDFSystem`
-function, which is the same as `build-asdf-system`, except for the `lisp`
-argument which is set to the given CL implementation.
-
-It can be used to define packages outside Nixpkgs, and, for example, add them
-into the package scope with `withOverrides` which will be discussed later on.
+function. It takes the same arguments as `build-asdf-system`. It can be used to
+define packages outside Nixpkgs, and, for example, add them into the package
+scope with `withOverrides` which will be discussed later on.
 
 ### Including an external package in scope {#lisp-including-external-pkg-in-scope}
 
diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index b8e0af0cc2bd..c90537694c1a 100644
--- a/pkgs/development/lisp-modules/nix-cl.nix
+++ b/pkgs/development/lisp-modules/nix-cl.nix
@@ -109,6 +109,8 @@ let
       # TODO(kasper): use propagatedBuildInputs
       lispLibs ? [],
 
+      ## PRIVATE, don't use
+
       # Derivation containing the CL implementation package
       pkg,
 
@@ -125,6 +127,8 @@ let
       # Created in build/asdf.lisp by `make` in ASDF source tree
       asdf,
 
+      ## end of PRIVATE
+
       # Some libraries have multiple systems under one project, for
       # example, cffi has cffi-grovel, cffi-toolchain etc.  By
       # default, only the `pname` system is build.
