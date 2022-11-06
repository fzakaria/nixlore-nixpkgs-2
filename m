From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] docs: examples & motivation
Date: Sun, 06 Nov 2022 13:11:34 +0000
Message-ID: <199851.patch.c27d39bce649@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851/commits/c27d39bce649c513afdbb0ec76aafb90a96455fa
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-lite/README.md  | 31 +++++++++++++++++--
 .../examples/all-packages/default.nix         |  3 ++
 .../examples/make-binary/build.lisp           | 26 ++++++++++++++++
 .../examples/make-binary/default.nix          | 17 ++++++++++
 .../examples/make-binary/demo.asd             | 11 +++++++
 .../examples/make-binary/src/demo.lisp        |  5 +++
 .../examples/make-binary/src/package.lisp     |  3 ++
 7 files changed, 94 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/lisp-modules-lite/examples/all-packages/default.nix
 create mode 100644 pkgs/development/lisp-modules-lite/examples/make-binary/build.lisp
 create mode 100644 pkgs/development/lisp-modules-lite/examples/make-binary/default.nix
 create mode 100644 pkgs/development/lisp-modules-lite/examples/make-binary/demo.asd
 create mode 100644 pkgs/development/lisp-modules-lite/examples/make-binary/src/demo.lisp
 create mode 100644 pkgs/development/lisp-modules-lite/examples/make-binary/src/package.lisp

diff --git a/pkgs/development/lisp-modules-lite/README.md b/pkgs/development/lisp-modules-lite/README.md
index 71a4188fa22d..efc45a493bfd 100644
--- a/pkgs/development/lisp-modules-lite/README.md
+++ b/pkgs/development/lisp-modules-lite/README.md
@@ -10,7 +10,7 @@ Called Lite because it’s relatively low complexity (LoC and layers of indirect
 
 - No QuickLisp
 - No pre-build step to check-in .nix code: the .nix you see is everything you need
-- All packages are independently tracked, loaded from authoritative source, and can be independently updated
+- All packages are independently tracked, loaded from authoritative source, and can (must!) be independently updated
 - Supports multi-system source repositories (e.g. cl-async exports cl-async, cl-async-ssl, cl-async-repl) with different dependencies
 - Fully relies ASDFv3 for finding systems: no path or system name rewriting
 - Leaves source repositories intact: no .asd file mangling
@@ -20,8 +20,35 @@ Called Lite because it’s relatively low complexity (LoC and layers of indirect
 
 ## TODO
 
-- Examples
+- More examples
 - More packages (sub-todo: specify which packages are must-haves)
 - Document the API (lispDerivation and lispMultiDerivation)
 - Document how to overwrite a package
 - Don’t use `CL_SOURCE_REGISTRY` but use source map files?
+- Don’t clobber existing `CL_SOURCE_REGISTRY`
+- Don't clobber existing `buildPhase` etc.
+- Complete the list of "standard mkDerivation args" (dontUnpack, ...)
+- Other lisps (currently hard-coded to SBCL)
+
+## Motivation
+
+Common Lisp (ASDFv3) and the common Nix derivation idiom are fundamentally at odds: Nix packages are commonly one-repository-one-package (or to be precise "one derivation one package"). ASDFv3 on the other hand has no problems exporting multiple packages ("systems") from a single repository. If you map that directly to a single derivation, you either have to duplicate dependencies across multiple derivations, or build too much code when you don't need it.
+
+Let's say you have a project that defines multiple systems. What do you build?
+
+- every possible derivation? Problem: you might not /want/ to build certain subsystems at all, particularly if both (the final project doesn’t need them) AND (they can’t be built on your particular system).
+- only one possible derivation? Problem: aside from getting into the ugly weeds of "which derivations does this package actually export vs which are just internal" (see e.g. cl-async, with cl-async-ssl (external) and cl-async-util (internal)), the real problem is when one single repository defines multiple systems in one .asd file (again see cl-async), you could end up loading e.g. cl-async-util from the derivation that only pre-compiled cl-async-base, and Lisp will say, "Ok this directory DOES define cl-async-util, it just hasn’t pre-compiled it yet, so let me just do that right now!", try to write in the /nix/store, and fail. There is no sane way out of this post-facto. I call this "the cl-async issue".
+
+The other lisp module implementations are smart about which package defines which systems. Based on QuickLisp, they export only those systems which are actually external. Unfortunately this isn't fool proof (see "https://github.com/NixOS/nixpkgs/pull/196818").
+
+This implementation, on the other hand, does nothing smart at all. It treats all derivations and their source as a black box. You explicitly list which systems it exports, and that's it. It relies on ASDF to find those systems in those derivations.
+
+The downside is a convoluted Nix implementation to figure out the actual dependency tree, particularly when multiple systems live in the same source derivation. To solve The Cl-async Issue, you need to ensure there is only ever exactly one copy of cl-async in the dependencies of the final project. This is a struggle in Nix, although it is possible. Notably this is done purely through the explicit dependencies as specified in the .nix hierarchy: no QuickLisp database nor .asd file introspection is done whatsoever.
+
+## Why not QuickLisp?
+
+QuickLisp and Nix solve the same problem: dependency management. The main benefit of QuickLisp for an end user is "just list your dependencies, and you're good to go": Nix offers the same.
+
+QuickLisp faces limitations that Nix doesn't need to worry about. Notably, it must be bootstrappable from pure Common Lisp without any dependencies. It has a low bus factor (basically just the one benevolent maintainer: Zach Beane). A discussion on this topic was held in 2016 on [Hacker News](https://news.ycombinator.com/item?id=13097333), and the comments ring just as true in 2022. Notably, someone laments the lack of alternative. I believe Nix can fill that gap.
+
+The other lisp modules leverage QuickLisp which helps bootstrap the list of packages and "known good versions", and updates. In this package, there are no special cases: every package must be included, managed and updated manually.
diff --git a/pkgs/development/lisp-modules-lite/examples/all-packages/default.nix b/pkgs/development/lisp-modules-lite/examples/all-packages/default.nix
new file mode 100644
index 000000000000..e4ee160bff2c
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/all-packages/default.nix
@@ -0,0 +1,3 @@
+{ pkgs ? import ../../../../.. {} }:
+
+pkgs.lispPackagesLite
diff --git a/pkgs/development/lisp-modules-lite/examples/make-binary/build.lisp b/pkgs/development/lisp-modules-lite/examples/make-binary/build.lisp
new file mode 100644
index 000000000000..e884b24919be
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/make-binary/build.lisp
@@ -0,0 +1,26 @@
+;; Raw ASDF-only part of the build process. Load this if you know for sure ASDF
+;; can find all dependencies.
+
+(require :asdf)
+
+(push (merge-pathnames #p"./") asdf:*central-registry*)
+
+(sb-ext:disable-debugger)
+
+(asdf:load-system :demo)
+
+(asdf:make "demo")
+
+;; Copyright © 2022  Hraban Luyat
+;;
+;; This program is free software: you can redistribute it and/or modify
+;; it under the terms of the GNU Affero General Public License as published
+;; by the Free Software Foundation, version 3 of the License.
+;;
+;; This program is distributed in the hope that it will be useful,
+;; but WITHOUT ANY WARRANTY; without even the implied warranty of
+;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+;; GNU Affero General Public License for more details.
+;;
+;; You should have received a copy of the GNU Affero General Public License
+;; along with this program.  If not, see <https://www.gnu.org/licenses/>.
diff --git a/pkgs/development/lisp-modules-lite/examples/make-binary/default.nix b/pkgs/development/lisp-modules-lite/examples/make-binary/default.nix
new file mode 100644
index 000000000000..13a29f39449b
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/make-binary/default.nix
@@ -0,0 +1,17 @@
+{ pkgs ? import ../../../../.. {} }:
+
+with pkgs.lispPackagesLite;
+
+lispDerivation {
+  # Added a bunch of unnecessary deps to see how this system handles
+  # deduplication
+  lispDependencies = [ alexandria arrow-macros cl-async cl-async-ssl ];
+  lispSystem = "demo";
+  version = "0.0.1";
+  src = ./.;
+  buildPhase = sbcl "build.lisp";
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp dist/demo "$out/bin/"
+  '';
+}
diff --git a/pkgs/development/lisp-modules-lite/examples/make-binary/demo.asd b/pkgs/development/lisp-modules-lite/examples/make-binary/demo.asd
new file mode 100644
index 000000000000..a35db7c2b7fe
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/make-binary/demo.asd
@@ -0,0 +1,11 @@
+(asdf:defsystem :demo
+  :description "Demo app"
+  :version "0.1"
+  :author "Hraban Luyat"
+  :build-operation "program-op"
+  :build-pathname "dist/demo"
+  :entry-point "demo:main"
+  :depends-on (:alexandria :cl-async)
+  :serial t
+  :components ((:file "src/package")
+               (:file "src/demo")))
diff --git a/pkgs/development/lisp-modules-lite/examples/make-binary/src/demo.lisp b/pkgs/development/lisp-modules-lite/examples/make-binary/src/demo.lisp
new file mode 100644
index 000000000000..a35ee95eb9d9
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/make-binary/src/demo.lisp
@@ -0,0 +1,5 @@
+(in-package :demo)
+
+(defun main (&rest args)
+  (format T "Have some variance: ~A~%" (alexandria:variance '(1 2 1 2 2 2 1 1 2 1)))
+  (format T "Sigkill is signal number ~A~%" as:+sigkill+))
diff --git a/pkgs/development/lisp-modules-lite/examples/make-binary/src/package.lisp b/pkgs/development/lisp-modules-lite/examples/make-binary/src/package.lisp
new file mode 100644
index 000000000000..9bf71ce490df
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/make-binary/src/package.lisp
@@ -0,0 +1,3 @@
+(defpackage :demo
+  (:use :cl)
+  (:export main))
