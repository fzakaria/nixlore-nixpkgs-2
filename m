From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] ocamlPackages.topkg: run phase hooks
Date: Wed, 26 May 2021 14:47:57 +0000
Message-ID: <124504.patch.840b8203e7fe@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/840b8203e7fe35205be535c20e9a80b3819328cb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mtime/default.nix   |  6 +++++-
 .../development/ocaml-modules/nocrypto/default.nix |  6 +++++-
 pkgs/development/ocaml-modules/notty/default.nix   |  7 +++++--
 pkgs/development/ocaml-modules/topkg/default.nix   | 12 ++++++++++--
 pkgs/development/ocaml-modules/uucp/default.nix    |  2 +-
 pkgs/development/ocaml-modules/vg/default.nix      | 14 +++++++++-----
 6 files changed, 35 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mtime/default.nix b/pkgs/development/ocaml-modules/mtime/default.nix
index 9fa302947e92..fbb290c99972 100644
--- a/pkgs/development/ocaml-modules/mtime/default.nix
+++ b/pkgs/development/ocaml-modules/mtime/default.nix
@@ -27,7 +27,11 @@ stdenv.mkDerivation {
   buildInputs = [ findlib topkg ]
   ++ optional jsooSupport js_of_ocaml;
 
-  buildPhase = "${topkg.buildPhase} --with-js_of_ocaml ${boolToString jsooSupport}";
+  buildPhase = ''
+    runHook preBuild
+    ${topkg.run} build --with-js_of_ocaml ${boolToString jsooSupport}
+    runHook postBuild
+  '';
 
   inherit (topkg) installPhase;
 
diff --git a/pkgs/development/ocaml-modules/nocrypto/default.nix b/pkgs/development/ocaml-modules/nocrypto/default.nix
index 055e6db3a645..e81e0a342edd 100644
--- a/pkgs/development/ocaml-modules/nocrypto/default.nix
+++ b/pkgs/development/ocaml-modules/nocrypto/default.nix
@@ -59,7 +59,11 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocamlbuild findlib topkg cpuid ocb-stubblr ];
   propagatedBuildInputs = [ cstruct ppx_deriving ppx_sexp_conv sexplib zarith ] ++ optional withLwt cstruct-lwt;
 
-  buildPhase = "${topkg.buildPhase} --accelerate false --with-lwt ${boolToString withLwt}";
+  buildPhase = ''
+    runHook preBuild
+    ${topkg.run} build --accelerate false --with-lwt ${boolToString withLwt}
+    runHook postBuild
+  '';
   inherit (topkg) installPhase;
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/notty/default.nix b/pkgs/development/ocaml-modules/notty/default.nix
index 8e1c5f38cb5d..94be0c4afed3 100644
--- a/pkgs/development/ocaml-modules/notty/default.nix
+++ b/pkgs/development/ocaml-modules/notty/default.nix
@@ -23,8 +23,11 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ result uucp uuseg uutf ] ++
                           optional withLwt lwt;
 
-  buildPhase = topkg.buildPhase
-  + " --with-lwt ${boolToString withLwt}";
+  buildPhase = ''
+    runHook preBuild
+    ${topkg.run} build --with-lwt ${boolToString withLwt}
+    runHook postBuild
+  '';
 
   inherit (topkg) installPhase;
 
diff --git a/pkgs/development/ocaml-modules/topkg/default.nix b/pkgs/development/ocaml-modules/topkg/default.nix
index 5c9fb2f92103..bcf5214ca742 100644
--- a/pkgs/development/ocaml-modules/topkg/default.nix
+++ b/pkgs/development/ocaml-modules/topkg/default.nix
@@ -38,8 +38,16 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ ocaml findlib ocamlbuild ];
   propagatedBuildInputs = param.propagatedBuildInputs or [];
 
-  buildPhase = "${run} build";
-  installPhase = "${opaline}/bin/opaline -prefix $out -libdir $OCAMLFIND_DESTDIR";
+  buildPhase = ''
+    runHook preBuild
+    ${run} build
+    runHook postBuild
+  '';
+  installPhase = ''
+    runHook preBuild
+    ${opaline}/bin/opaline -prefix $out -libdir $OCAMLFIND_DESTDIR
+    runHook postBuild
+  '';
 
   passthru = { inherit run; };
 
diff --git a/pkgs/development/ocaml-modules/uucp/default.nix b/pkgs/development/ocaml-modules/uucp/default.nix
index bb70ff6a4b7e..a3ec085e0152 100644
--- a/pkgs/development/ocaml-modules/uucp/default.nix
+++ b/pkgs/development/ocaml-modules/uucp/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
 
   buildPhase = ''
     runHook preBuild
-    ${topkg.buildPhase} --with-cmdliner false --tests ${lib.boolToString doCheck}
+    ${topkg.run} build --with-cmdliner false --tests ${lib.boolToString doCheck}
     runHook postBuild
   '';
 
diff --git a/pkgs/development/ocaml-modules/vg/default.nix b/pkgs/development/ocaml-modules/vg/default.nix
index a9a4c0d3d6b4..5d6110ae553c 100644
--- a/pkgs/development/ocaml-modules/vg/default.nix
+++ b/pkgs/development/ocaml-modules/vg/default.nix
@@ -34,11 +34,15 @@ stdenv.mkDerivation {
                           ++ optionals pdfBackend [ uutf otfm ]
                           ++ optionals htmlcBackend [ js_of_ocaml js_of_ocaml-ppx ];
 
-  buildPhase = topkg.buildPhase
-    + " --with-uutf ${boolToString pdfBackend}"
-    + " --with-otfm ${boolToString pdfBackend}"
-    + " --with-js_of_ocaml ${boolToString htmlcBackend}"
-    + " --with-cairo2 false";
+  buildPhase = ''
+    runHook preBuild
+    ${topkg.run} build \
+      --with-uutf ${boolToString pdfBackend} \
+      --with-otfm ${boolToString pdfBackend} \
+      --with-js_of_ocaml ${boolToString htmlcBackend} \
+      --with-cairo2 false
+    runHook postBuild
+  '';
 
   inherit (topkg) installPhase;
 
