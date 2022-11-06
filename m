From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] Document Flake support
Date: Sun, 06 Nov 2022 13:11:45 +0000
Message-ID: <199851.patch.5740640e78ae@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851/commits/5740640e78ae4c8cc15fdd7e9e3d93a712c1c92f
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-lite/README.md  |  7 +-
 .../examples/flake/README.md                  |  9 +++
 .../examples/flake/default.nix                | 16 ++++
 .../lisp-modules-lite/examples/flake/demo.asd |  9 +++
 .../examples/flake/flake.lock                 | 75 +++++++++++++++++++
 .../examples/flake/flake.nix                  | 50 +++++++++++++
 .../examples/flake/main.lisp                  | 27 +++++++
 7 files changed, 192 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/lisp-modules-lite/examples/flake/README.md
 create mode 100644 pkgs/development/lisp-modules-lite/examples/flake/default.nix
 create mode 100644 pkgs/development/lisp-modules-lite/examples/flake/demo.asd
 create mode 100644 pkgs/development/lisp-modules-lite/examples/flake/flake.lock
 create mode 100644 pkgs/development/lisp-modules-lite/examples/flake/flake.nix
 create mode 100644 pkgs/development/lisp-modules-lite/examples/flake/main.lisp

diff --git a/pkgs/development/lisp-modules-lite/README.md b/pkgs/development/lisp-modules-lite/README.md
index 3b86e95918f8..69bb7754698c 100644
--- a/pkgs/development/lisp-modules-lite/README.md
+++ b/pkgs/development/lisp-modules-lite/README.md
@@ -48,6 +48,7 @@ with lispPackagesLite;
 3. Run the following command:
 
 ```sh
+# This will take a few minutes. That is normal.
 nix run nixpkgs#nix-prefetch-github -- --nix --rev feat/lisp-packages-lite hraban nixpkgs | grep 'rev\|sha'
 ```
 
@@ -179,6 +180,7 @@ The implementation details:
 - Fully relies on ASDFv3 for finding systems: no path or system name rewriting in code
 - Automatic dependency resolution of all lisp modules
 - Automatic “deduplication” of lisp modules in dependency graph (i.e. any source derivation is only ever included once, and all systems for which it’s being loaded are passed in that one single call)
+- Flake support
 
 The trade-off is in favour of robustness, at the cost of more human work in managing the Nix derivation definitions.
 
@@ -345,6 +347,10 @@ This fetches a specific copy of my feature branch, loads only the `lispPackagesL
 
 You would have to manually update both the revision and sha256 explicitly, when changes happen to this feature branch. If (God forbid) you want future proofing, please fork the repo--I could delete or garbage collect my copy.
 
+### Flakes
+
+See the [flake example](examples/flake) for a demo which builds a `nix run` compatible binary.
+
 ### Setting custom Lisp
 
 By default this package uses SBCL, but you can use any Lisp you want. Pass a supported Lisp derivation as the `lisp` argument to override.
@@ -450,7 +456,6 @@ At this point you’d have an updated packages.nix and the user would need to:
 
 ### Decisions to make about future direction
 
-- Flakes? How much, if any support? All-in? Is it the future or a parallel universe?
 - Should this be part of nixpkgs or stand-alone? I think nixpkgs: this is, itself, a collection of packages, and the point is to democratize Common Lisp’s package management. I have a feeling that’s the point of projects that do belong in nixpkgs, but I’m not certain--I also heard something about a departure from the nixpkgs channel in the brave new world of flakes, so TBD. I certainly don’t want this to end up under another BDFL’s auspice.
 
 ## Comparison to `lisp-modules` and `lisp-modules-new`
diff --git a/pkgs/development/lisp-modules-lite/examples/flake/README.md b/pkgs/development/lisp-modules-lite/examples/flake/README.md
new file mode 100644
index 000000000000..5785a11188f1
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/flake/README.md
@@ -0,0 +1,9 @@
+# Flake demonstration of lispPackagesLite
+
+Copy this entire directory to a temporary directory. Don’t run it from the `nixpkgs` source unless you like waiting.
+
+Usage:
+
+```
+nix run
+```
diff --git a/pkgs/development/lisp-modules-lite/examples/flake/default.nix b/pkgs/development/lisp-modules-lite/examples/flake/default.nix
new file mode 100644
index 000000000000..f4a8d08cb1df
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/flake/default.nix
@@ -0,0 +1,16 @@
+{ pkgs ? import ../../../../.. {} }:
+
+with pkgs.lispPackagesLite;
+lispDerivation {
+  # Added a bunch of unnecessary deps to see how this system handles
+  # deduplication
+  lispDependencies = [ alexandria arrow-macros cl-async cl-async-ssl ];
+  lispSystem = "demo";
+  version = "0.0.1";
+  src = pkgs.lib.cleanSource ./.;
+  # Binary is automatically built using ASDF’s :build-operation "program-op"
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp dist/demo "$out/bin/"
+  '';
+}
diff --git a/pkgs/development/lisp-modules-lite/examples/flake/demo.asd b/pkgs/development/lisp-modules-lite/examples/flake/demo.asd
new file mode 100644
index 000000000000..b1e302138ae6
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/flake/demo.asd
@@ -0,0 +1,9 @@
+(asdf:defsystem :demo
+  :class :package-inferred-system
+  :description "Demo app"
+  :version "0.1"
+  :author "Hraban Luyat"
+  :build-operation "program-op"
+  :build-pathname "dist/demo"
+  :entry-point "demo:main"
+  :depends-on ("demo/main"))
diff --git a/pkgs/development/lisp-modules-lite/examples/flake/flake.lock b/pkgs/development/lisp-modules-lite/examples/flake/flake.lock
new file mode 100644
index 000000000000..3122fd8a20c4
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/flake/flake.lock
@@ -0,0 +1,75 @@
+{
+  "nodes": {
+    "asdf-src": {
+      "flake": false,
+      "locked": {
+        "lastModified": 1668734764,
+        "narHash": "sha256-9pYtv8aUurqrjL9IA0YpBGdWaZO7xKKXppe43nj+ays=",
+        "ref": "refs/heads/master",
+        "rev": "fe6e3ab741c71ecebc8503e20637d4c940326421",
+        "revCount": 4040,
+        "type": "git",
+        "url": "https://gitlab.common-lisp.net/asdf/asdf"
+      },
+      "original": {
+        "type": "git",
+        "url": "https://gitlab.common-lisp.net/asdf/asdf"
+      }
+    },
+    "flake-utils": {
+      "locked": {
+        "lastModified": 1667395993,
+        "narHash": "sha256-nuEHfE/LcWyuSWnS8t12N1wc105Qtau+/OdUAjtQ0rA=",
+        "owner": "numtide",
+        "repo": "flake-utils",
+        "rev": "5aed5285a952e0b949eb3ba02c12fa4fcfef535f",
+        "type": "github"
+      },
+      "original": {
+        "owner": "numtide",
+        "repo": "flake-utils",
+        "type": "github"
+      }
+    },
+    "hly-nixpkgs": {
+      "locked": {
+        "lastModified": 1669619182,
+        "narHash": "sha256-EtxEelGR5AyavXz9AlpSTueXw1mS0wcDAnsXK6XxfZ8=",
+        "owner": "hraban",
+        "repo": "nixpkgs",
+        "rev": "a2ac266f236150af30f9eb624c2e9e0ab1359a09",
+        "type": "github"
+      },
+      "original": {
+        "owner": "hraban",
+        "ref": "feat/lisp-packages-lite",
+        "repo": "nixpkgs",
+        "type": "github"
+      }
+    },
+    "nixpkgs": {
+      "locked": {
+        "lastModified": 1669597967,
+        "narHash": "sha256-R+2NaDkXsYkOpFOhmVR8jBZ77Pq55Z6ilaqwFLLn000=",
+        "owner": "NixOS",
+        "repo": "nixpkgs",
+        "rev": "be9e3762e719211368d186f547f847737baad720",
+        "type": "github"
+      },
+      "original": {
+        "id": "nixpkgs",
+        "type": "indirect"
+      }
+    },
+    "root": {
+      "inputs": {
+        "asdf-src": "asdf-src",
+        "flake-utils": "flake-utils",
+        "hly-nixpkgs": "hly-nixpkgs",
+        "nixpkgs": "nixpkgs"
+      }
+    }
+  },
+  "root": "root",
+  "version": 7
+}
diff --git a/pkgs/development/lisp-modules-lite/examples/flake/flake.nix b/pkgs/development/lisp-modules-lite/examples/flake/flake.nix
new file mode 100644
index 000000000000..2f05e4acc16e
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/flake/flake.nix
@@ -0,0 +1,50 @@
+{
+  description = "Demo lispPackagesLite app using flakes";
+  inputs = {
+    flake-utils.url = "github:numtide/flake-utils";
+    hly-nixpkgs.url = "github:hraban/nixpkgs/feat/lisp-packages-lite";
+    # This is how you would override a package or include a new one
+    asdf-src = {
+      url = "git+https://gitlab.common-lisp.net/asdf/asdf";
+      flake = false;
+    };
+  };
+  outputs = {
+    self, nixpkgs, asdf-src, hly-nixpkgs, flake-utils
+  }:
+    flake-utils.lib.eachDefaultSystem (system:
+      let
+        pkgs = import nixpkgs { inherit system; };
+        inherit (pkgs.callPackage hly-nixpkgs {}) lispPackagesLite;
+      in
+      with lispPackagesLite;
+      let
+        # Create a new lisp dependency on the fly from source. Note: this is not
+        # the same as overridePackage - for overriding a deeper dependency to
+        # automatically be picked up by other dependencies, make sure to see
+        # that example. This is just for adding an entirely new dependency.
+        asdf = lispDerivation { src = asdf-src; lispSystem = "asdf"; };
+      in
+        {
+          packages = {
+            default = lispDerivation {
+              lispSystem = "demo";
+              lispDependencies = [
+                # This is our own copy of asdf
+                asdf
+                # This came from the with lispPackagesLite scope
+                alexandria
+                arrow-macros
+              ];
+              src = pkgs.lib.cleanSource ./.;
+              installPhase = ''
+                mkdir -p "$out/bin"
+                cp dist/demo "$out/bin/"
+              '';
+              meta = {
+                license = "AGPLv3";
+              };
+            };
+          };
+        });
+  }
diff --git a/pkgs/development/lisp-modules-lite/examples/flake/main.lisp b/pkgs/development/lisp-modules-lite/examples/flake/main.lisp
new file mode 100644
index 000000000000..b6ce211ab7cc
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/flake/main.lisp
@@ -0,0 +1,27 @@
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
+
+(uiop:define-package #:demo
+  (:nicknames #:demo/main)
+  (:use #:cl #:arrow-macros)
+  (:local-nicknames (#:alex #:alexandria))
+  (:import-from #:alexandria)
+  (:export #:main))
+
+(in-package #:demo/main)
+
+(defun main (&rest args)
+  (->> '(1 2 3)
+       alex:proper-list-p
+       (format T "Hello from flakes: ~A~%")))
