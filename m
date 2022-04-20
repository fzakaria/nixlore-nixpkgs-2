From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libinput: fix docs build
Date: Wed, 20 Apr 2022 06:36:33 +0000
Message-ID: <169401.patch.eda888e82165@nixpkgs.nixlore.dev>
In-Reply-To: <169401@nixpkgs.nixlore.dev>
References: <169401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169401/commits/eda888e821659ea15075dd21676f42e902c65da0
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 818de15e48953cf0a3ffc65ae42d07ffe83acca7)
---
 .../libraries/libinput/default.nix            | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index 30919baf5c04..89bdc15ff62c 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -11,6 +11,7 @@
 , documentationSupport ? false
 , doxygen
 , graphviz
+, runCommand
 , eventGUISupport ? false
 , cairo
 , glib
@@ -26,19 +27,19 @@ let
   mkFlag = optSet: flag: "-D${flag}=${lib.boolToString optSet}";
 
   sphinx-build =
-    python3.pkgs.sphinx.overrideAttrs (attrs: {
-      propagatedBuildInputs =
-        attrs.propagatedBuildInputs
-        ++ (with python3.pkgs; [
-          recommonmark
-          sphinx_rtd_theme
-        ]);
-
-      postFixup = attrs.postFixup or "" + ''
-        # Do not propagate Python
-        rm $out/nix-support/propagated-build-inputs
-      '';
-    });
+    let
+      env = python3.withPackages (pp: with pp; [
+        sphinx
+        recommonmark
+        sphinx_rtd_theme
+      ]);
+    in
+    # Expose only the sphinx-build binary to avoid contaminating
+    # everything with Sphinx’s Python environment.
+    runCommand "sphinx-build" { } ''
+      mkdir -p "$out/bin"
+      ln -s "${env}/bin/sphinx-build" "$out/bin"
+    '';
 in
 
 stdenv.mkDerivation rec {
