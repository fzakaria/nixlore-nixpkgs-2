From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixopsUnstable: fix build
Date: Fri, 07 Oct 2022 05:14:08 +0000
Message-ID: <194865.patch.f439af5ce6d9@nixpkgs.nixlore.dev>
In-Reply-To: <194865@nixpkgs.nixlore.dev>
References: <194865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194865/commits/f439af5ce6d91934e877c75f8f308c12016b99b9
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nixops/default.nix     | 19 +++++++++++++++++--
 .../poetry2nix/overrides/build-systems.json   |  9 ++++++++-
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index c1eebc1f150a..ab7afa921c82 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -42,18 +42,33 @@ let
         overrides
 
         # Make nixops pluginable
-        (self: super: {
+        (self: super: let
+          # Create a fake sphinx directory that doesn't pull the entire setup hook and incorrect python machinery
+          sphinx = pkgs.runCommand "sphinx" {} ''
+            mkdir -p $out/bin
+            for f in ${pkgs.python3.pkgs.sphinx}/bin/*; do
+              ln -s $f $out/bin/$(basename $f)
+            done
+          '';
+
+        in {
           nixops = super.__toPluginAble {
             drv = super.nixops;
             finalDrv = self.nixops;
 
-            nativeBuildInputs = [ self.sphinx ];
+            nativeBuildInputs = [ sphinx ];
+
             postInstall = ''
               doc_cache=$(mktemp -d)
               sphinx-build -b man -d $doc_cache doc/ $out/share/man/man1
 
               html=$(mktemp -d)
               sphinx-build -b html -d $doc_cache doc/ $out/share/nixops/doc
+
+              # Override buggy nixpkgs function
+              pythonOutputDistPhase() {
+                echo "no-op output dist phase"
+              }
             '';
 
           };
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
index 1848556c8c19..79625f52e7b8 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
@@ -2052,6 +2052,9 @@
   "boschshcpy": [
     "setuptools"
   ],
+  "boto": [
+    "setuptools"
+  ],
   "boto3": [
     "setuptools"
   ],
@@ -7648,6 +7651,9 @@
   "libvirt": [
     "setuptools"
   ],
+  "libvirt-python": [
+    "setuptools"
+  ],
   "license-expression": [
     "setuptools",
     "setuptools-scm"
@@ -16721,7 +16727,8 @@
     "setuptools"
   ],
   "typing-extensions": [
-    "flit-core"
+    "flit-core",
+    "setuptools"
   ],
   "typing-inspect": [
     "setuptools"
