From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] treewide: replace createFindlibDestdir with equivalent preInstall hook
Date: Wed, 26 May 2021 14:48:05 +0000
Message-ID: <124504.patch.2970401f94dd@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/2970401f94dd5dff919a7fc145e3c1da5b001bff
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #121991. `createFindlibDestdir` has the flaw of running mkdir as
part of a setup hook which can fail in `nix-shell` when the store is
mounted read only. Additionally the `mkdir` is executed at an “improper”
time when it really should be done in `installPhase`.

Fixing the flaw in the feature of the setup hook would require to either
override `installPhase` somehow or `preInstall` which would both break
existing derivations and require extensive refactoring. Thus we instead
opt to remove this feature altogether since we won't be needing in the
future anyways (dune install doesn't require us to create
`$OCAMLFIND_DESTDIR`).
---
 pkgs/applications/misc/stog/default.nix                  | 4 +++-
 pkgs/applications/science/logic/coq/default.nix          | 4 +++-
 pkgs/build-support/ocaml/default.nix                     | 5 ++++-
 pkgs/build-support/ocaml/oasis.nix                       | 4 +++-
 pkgs/development/compilers/mezzo/default.nix             | 4 +++-
 pkgs/development/ocaml-modules/bap/default.nix           | 5 +++--
 pkgs/development/ocaml-modules/batteries/default.nix     | 4 +++-
 pkgs/development/ocaml-modules/benchmark/default.nix     | 4 +++-
 pkgs/development/ocaml-modules/biniou/1.0.nix            | 9 ++++-----
 pkgs/development/ocaml-modules/bitv/default.nix          | 4 +++-
 pkgs/development/ocaml-modules/bolt/default.nix          | 4 +++-
 pkgs/development/ocaml-modules/calendar/default.nix      | 4 +++-
 pkgs/development/ocaml-modules/camlzip/default.nix       | 4 +++-
 pkgs/development/ocaml-modules/camomile/0.8.2.nix        | 4 +++-
 pkgs/development/ocaml-modules/camomile/0.8.5.nix        | 4 +++-
 pkgs/development/ocaml-modules/cil/default.nix           | 4 +++-
 pkgs/development/ocaml-modules/config-file/default.nix   | 4 +++-
 pkgs/development/ocaml-modules/cryptgps/default.nix      | 4 +++-
 pkgs/development/ocaml-modules/csv/1.5.nix               | 3 +--
 pkgs/development/ocaml-modules/curses/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/dolmen/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/dolog/default.nix         | 4 +++-
 pkgs/development/ocaml-modules/dum/default.nix           | 4 +++-
 pkgs/development/ocaml-modules/dypgen/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/easy-format/default.nix   | 4 +++-
 pkgs/development/ocaml-modules/elina/default.nix         | 4 +++-
 pkgs/development/ocaml-modules/enumerate/default.nix     | 4 +++-
 pkgs/development/ocaml-modules/erm_xml/default.nix       | 4 +++-
 pkgs/development/ocaml-modules/erm_xmpp/default.nix      | 3 +--
 pkgs/development/ocaml-modules/expat/0.9.nix             | 4 +++-
 pkgs/development/ocaml-modules/expat/default.nix         | 4 +++-
 pkgs/development/ocaml-modules/extlib/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/fieldslib/default.nix     | 4 +++-
 pkgs/development/ocaml-modules/functory/default.nix      | 4 +++-
 pkgs/development/ocaml-modules/gen/default.nix           | 4 +++-
 pkgs/development/ocaml-modules/gtktop/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/higlo/default.nix         | 4 +++-
 pkgs/development/ocaml-modules/inifiles/default.nix      | 4 +++-
 pkgs/development/ocaml-modules/inotify/default.nix       | 4 +++-
 pkgs/development/ocaml-modules/iri/default.nix           | 4 +++-
 pkgs/development/ocaml-modules/iso8601/default.nix       | 4 +++-
 pkgs/development/ocaml-modules/javalib/default.nix       | 4 +++-
 pkgs/development/ocaml-modules/lablgl/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix    | 4 +++-
 .../development/ocaml-modules/lablgtk-extras/default.nix | 4 +++-
 pkgs/development/ocaml-modules/labltk/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/lwt_react/default.nix     | 4 +++-
 pkgs/development/ocaml-modules/macaque/default.nix       | 4 +++-
 pkgs/development/ocaml-modules/magick/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/mlgmp/default.nix         | 4 +++-
 pkgs/development/ocaml-modules/mysql/default.nix         | 4 +++-
 pkgs/development/ocaml-modules/num/default.nix           | 5 +++--
 pkgs/development/ocaml-modules/ocaml-cairo/default.nix   | 4 +++-
 pkgs/development/ocaml-modules/ocaml-libvirt/default.nix | 4 +++-
 pkgs/development/ocaml-modules/ocaml-text/default.nix    | 4 +++-
 pkgs/development/ocaml-modules/ocamlnat/default.nix      | 4 +++-
 pkgs/development/ocaml-modules/ocamlnet/default.nix      | 4 +++-
 pkgs/development/ocaml-modules/ocamlsdl/default.nix      | 4 +++-
 pkgs/development/ocaml-modules/ocf/default.nix           | 4 +++-
 pkgs/development/ocaml-modules/ocp-ocamlres/default.nix  | 6 ++++--
 .../development/ocaml-modules/ocplib-simplex/default.nix | 4 +++-
 .../ocaml-modules/ocsigen-deriving/default.nix           | 4 +++-
 .../development/ocaml-modules/ocsigen-server/default.nix | 4 +++-
 pkgs/development/ocaml-modules/ocsigen-start/default.nix | 4 +++-
 .../ocaml-modules/ocsigen-toolkit/default.nix            | 3 +--
 pkgs/development/ocaml-modules/ocurl/default.nix         | 4 +++-
 pkgs/development/ocaml-modules/odn/default.nix           | 3 +--
 pkgs/development/ocaml-modules/omd/default.nix           | 4 +++-
 pkgs/development/ocaml-modules/optcomp/default.nix       | 3 +--
 pkgs/development/ocaml-modules/ounit/default.nix         | 4 +++-
 pkgs/development/ocaml-modules/piqi-ocaml/default.nix    | 6 ++++--
 pkgs/development/ocaml-modules/piqi/default.nix          | 3 +--
 pkgs/development/ocaml-modules/pprint/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/ppx_tools/default.nix     | 4 +++-
 pkgs/development/ocaml-modules/process/default.nix       | 4 +++-
 pkgs/development/ocaml-modules/pycaml/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/sawja/default.nix         | 4 +++-
 pkgs/development/ocaml-modules/sedlex/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/seq/default.nix           | 4 +++-
 pkgs/development/ocaml-modules/sodium/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/sosa/default.nix          | 4 +++-
 pkgs/development/ocaml-modules/sqlite3EZ/default.nix     | 4 +++-
 pkgs/development/ocaml-modules/syslog/default.nix        | 4 +++-
 pkgs/development/ocaml-modules/type_conv/108.08.00.nix   | 4 +++-
 pkgs/development/ocaml-modules/type_conv/109.60.01.nix   | 4 +++-
 pkgs/development/ocaml-modules/ulex/default.nix          | 4 +++-
 pkgs/development/ocaml-modules/wasm/default.nix          | 4 +++-
 pkgs/development/ocaml-modules/xml-light/default.nix     | 3 +--
 pkgs/development/ocaml-modules/xtmpl/default.nix         | 4 +++-
 pkgs/development/tools/ocaml/oasis/default.nix           | 3 +--
 pkgs/development/tools/ocaml/ocamlscript/default.nix     | 6 ++++--
 91 files changed, 262 insertions(+), 108 deletions(-)

diff --git a/pkgs/applications/misc/stog/default.nix b/pkgs/applications/misc/stog/default.nix
index 442750837bb5..7222f10368b5 100644
--- a/pkgs/applications/misc/stog/default.nix
+++ b/pkgs/applications/misc/stog/default.nix
@@ -16,7 +16,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocaml uutf ];
   propagatedBuildInputs = [ findlib omd ppx_blob ocf ptime uri xtmpl ocaml_lwt higlo ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p $OCAMLFIND_DESTDIR
+  '';
 
   patches = [ ./install.patch ./uri.patch ];
 
diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index cd19b9a94424..1d2f2e09dd91 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -164,7 +164,9 @@ self = stdenv.mkDerivation {
   buildFlags = [ "revision" "coq" "coqide" "bin/votour" ];
   enableParallelBuilding = true;
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   postInstall = ''
     cp bin/votour $out/bin/
diff --git a/pkgs/build-support/ocaml/default.nix b/pkgs/build-support/ocaml/default.nix
index 88ed3dfc2c2f..c577bb2a160f 100644
--- a/pkgs/build-support/ocaml/default.nix
+++ b/pkgs/build-support/ocaml/default.nix
@@ -27,8 +27,11 @@ stdenv.mkDerivation (args // {
     ''
   else setupHook;
 
-  inherit createFindlibDestdir;
   inherit dontStrip;
 
   meta = defaultMeta // meta;
+} // lib.optionalAttrs createFindlibDestdir {
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '' + (args.preInstall or "");
 })
diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
index ee231a6e258c..eadfb2d68948 100644
--- a/pkgs/build-support/ocaml/oasis.nix
+++ b/pkgs/build-support/ocaml/oasis.nix
@@ -17,7 +17,6 @@ stdenv.mkDerivation (args // {
 
   buildInputs = [ ocaml findlib ocamlbuild ocaml_oasis ] ++ buildInputs;
 
-  inherit createFindlibDestdir;
   inherit dontStrip;
 
   buildPhase = ''
@@ -37,6 +36,9 @@ stdenv.mkDerivation (args // {
   installPhase = ''
     runHook preInstall
     mkdir -p $out
+  '' + lib.optionalString createFindlibDestdir ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '' + ''
     ocaml setup.ml -install
     runHook postInstall
   '';
diff --git a/pkgs/development/compilers/mezzo/default.nix b/pkgs/development/compilers/mezzo/default.nix
index 1710fb986ead..a3692ee31eca 100644
--- a/pkgs/development/compilers/mezzo/default.nix
+++ b/pkgs/development/compilers/mezzo/default.nix
@@ -29,7 +29,9 @@ stdenv.mkDerivation {
     --replace '@1..3' '@1..2+3'
   '';
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   postInstall = ''
     mkdir $out/bin
diff --git a/pkgs/development/ocaml-modules/bap/default.nix b/pkgs/development/ocaml-modules/bap/default.nix
index c1cb7de2d188..0645af22afbb 100644
--- a/pkgs/development/ocaml-modules/bap/default.nix
+++ b/pkgs/development/ocaml-modules/bap/default.nix
@@ -29,8 +29,6 @@ stdenv.mkDerivation rec {
      sha256 = "0d69jd28z4g64mglq94kj5imhmk5f6sgcsh9q2nij3b0arpcliwk";
   };
 
-  createFindlibDestdir = true;
-
   setupHook = writeText "setupHook.sh" ''
     export CAML_LD_LIBRARY_PATH="''${CAML_LD_LIBRARY_PATH-}''${CAML_LD_LIBRARY_PATH:+:}''$1/lib/ocaml/${ocaml.version}/site-lib/${name}/"
     export CAML_LD_LIBRARY_PATH="''${CAML_LD_LIBRARY_PATH-}''${CAML_LD_LIBRARY_PATH:+:}''$1/lib/ocaml/${ocaml.version}/site-lib/${name}-llvm-plugins/"
@@ -49,15 +47,18 @@ stdenv.mkDerivation rec {
                             piqi-ocaml uuidm frontc yojson ];
 
   installPhase = ''
+    runHook preInstall
     export OCAMLPATH=$OCAMLPATH:$OCAMLFIND_DESTDIR;
     export PATH=$PATH:$out/bin
     export CAML_LD_LIBRARY_PATH=''${CAML_LD_LIBRARY_PATH-}''${CAML_LD_LIBRARY_PATH:+:}$OCAMLFIND_DESTDIR/bap-plugin-llvm/:$OCAMLFIND_DESTDIR/bap/
     mkdir -p $out/lib/bap
+    mkdir -p "$OCAMLFIND_DESTDIR"
     make install
     rm $out/bin/baptop
     makeWrapper ${utop}/bin/utop $out/bin/baptop --prefix OCAMLPATH : $OCAMLPATH --prefix PATH : $PATH --add-flags "-ppx ppx-bap -short-paths -require \"bap.top\""
     wrapProgram $out/bin/bapbuild --prefix OCAMLPATH : $OCAMLPATH --prefix PATH : $PATH
     ln -s $sigs $out/share/bap/sigs.zip
+    runHook postInstall
   '';
 
   disableIda = "--disable-ida";
diff --git a/pkgs/development/ocaml-modules/batteries/default.nix b/pkgs/development/ocaml-modules/batteries/default.nix
index 7785a70e0509..81335411283e 100644
--- a/pkgs/development/ocaml-modules/batteries/default.nix
+++ b/pkgs/development/ocaml-modules/batteries/default.nix
@@ -17,7 +17,9 @@ stdenv.mkDerivation {
   doCheck = lib.versionAtLeast ocaml.version "4.04" && !stdenv.isAarch64;
   checkTarget = "test";
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "http://batteries.forge.ocamlcore.org/";
diff --git a/pkgs/development/ocaml-modules/benchmark/default.nix b/pkgs/development/ocaml-modules/benchmark/default.nix
index 07432dd7c6e7..46c5f30b6043 100644
--- a/pkgs/development/ocaml-modules/benchmark/default.nix
+++ b/pkgs/development/ocaml-modules/benchmark/default.nix
@@ -12,7 +12,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ocamlbuild ocaml_pcre ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "http://ocaml-benchmark.forge.ocamlcore.org/";
diff --git a/pkgs/development/ocaml-modules/biniou/1.0.nix b/pkgs/development/ocaml-modules/biniou/1.0.nix
index 795e63401290..7c205290f3e3 100644
--- a/pkgs/development/ocaml-modules/biniou/1.0.nix
+++ b/pkgs/development/ocaml-modules/biniou/1.0.nix
@@ -18,14 +18,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ocaml findlib easy-format ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+    mkdir -p "$out/bin"
+  '';
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  preBuild = ''
-    mkdir $out/bin
-  '';
-
   meta = with lib; {
     description = "A binary data format designed for speed, safety, ease of use and backward compatibility as protocols evolve";
     homepage = webpage;
diff --git a/pkgs/development/ocaml-modules/bitv/default.nix b/pkgs/development/ocaml-modules/bitv/default.nix
index 23e8d145a308..1a4319343814 100644
--- a/pkgs/development/ocaml-modules/bitv/default.nix
+++ b/pkgs/development/ocaml-modules/bitv/default.nix
@@ -15,7 +15,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ autoreconfHook which ocaml findlib ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "A bit vector library for OCaml";
diff --git a/pkgs/development/ocaml-modules/bolt/default.nix b/pkgs/development/ocaml-modules/bolt/default.nix
index 54bc28697ec4..50275fa64d6f 100644
--- a/pkgs/development/ocaml-modules/bolt/default.nix
+++ b/pkgs/development/ocaml-modules/bolt/default.nix
@@ -43,7 +43,9 @@ EOF
   # option. Installation is handled by ocamlfind.
   dontAddPrefix = true;
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   buildFlags = [ "all" ];
 
diff --git a/pkgs/development/ocaml-modules/calendar/default.nix b/pkgs/development/ocaml-modules/calendar/default.nix
index 1210ed41dc2b..d2bec0592005 100644
--- a/pkgs/development/ocaml-modules/calendar/default.nix
+++ b/pkgs/development/ocaml-modules/calendar/default.nix
@@ -9,7 +9,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ocaml findlib];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta =  {
     homepage = "https://forge.ocamlcore.org/projects/calendar/";
diff --git a/pkgs/development/ocaml-modules/camlzip/default.nix b/pkgs/development/ocaml-modules/camlzip/default.nix
index c2c2e98b2e06..07c34d92e8aa 100644
--- a/pkgs/development/ocaml-modules/camlzip/default.nix
+++ b/pkgs/development/ocaml-modules/camlzip/default.nix
@@ -39,7 +39,9 @@ stdenv.mkDerivation {
 
   inherit (param) patches;
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   postPatch = param.postPatchInit + ''
     substituteInPlace Makefile \
diff --git a/pkgs/development/ocaml-modules/camomile/0.8.2.nix b/pkgs/development/ocaml-modules/camomile/0.8.2.nix
index 79c7a46e6e99..e1f1e8255db0 100644
--- a/pkgs/development/ocaml-modules/camomile/0.8.2.nix
+++ b/pkgs/development/ocaml-modules/camomile/0.8.2.nix
@@ -15,7 +15,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ocaml findlib camlp4];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "http://camomile.sourceforge.net/";
diff --git a/pkgs/development/ocaml-modules/camomile/0.8.5.nix b/pkgs/development/ocaml-modules/camomile/0.8.5.nix
index 67bd8b8c755d..83a45da856fd 100644
--- a/pkgs/development/ocaml-modules/camomile/0.8.5.nix
+++ b/pkgs/development/ocaml-modules/camomile/0.8.5.nix
@@ -16,7 +16,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ocaml findlib camlp4];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "https://github.com/yoriyuki/Camomile/tree/master/Camomile";
diff --git a/pkgs/development/ocaml-modules/cil/default.nix b/pkgs/development/ocaml-modules/cil/default.nix
index 3aefe2eb874c..a45ed18b257f 100644
--- a/pkgs/development/ocaml-modules/cil/default.nix
+++ b/pkgs/development/ocaml-modules/cil/default.nix
@@ -13,7 +13,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ perl ocaml findlib ocamlbuild ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   preConfigure = ''
     substituteInPlace Makefile.in --replace 'MACHDEPCC=gcc' 'MACHDEPCC=$(CC)'
diff --git a/pkgs/development/ocaml-modules/config-file/default.nix b/pkgs/development/ocaml-modules/config-file/default.nix
index 29c7cd61c3f5..469a92a07ac8 100644
--- a/pkgs/development/ocaml-modules/config-file/default.nix
+++ b/pkgs/development/ocaml-modules/config-file/default.nix
@@ -10,7 +10,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib camlp4 ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "http://config-file.forge.ocamlcore.org/";
diff --git a/pkgs/development/ocaml-modules/cryptgps/default.nix b/pkgs/development/ocaml-modules/cryptgps/default.nix
index 6011c6953baa..760f21566c25 100644
--- a/pkgs/development/ocaml-modules/cryptgps/default.nix
+++ b/pkgs/development/ocaml-modules/cryptgps/default.nix
@@ -17,7 +17,9 @@ stdenv.mkDerivation {
 
   dontConfigure = true;	# Skip configure phase
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "http://projects.camlcity.org/projects/cryptgps.html";
diff --git a/pkgs/development/ocaml-modules/csv/1.5.nix b/pkgs/development/ocaml-modules/csv/1.5.nix
index 85a706db9e2b..647905cdea62 100644
--- a/pkgs/development/ocaml-modules/csv/1.5.nix
+++ b/pkgs/development/ocaml-modules/csv/1.5.nix
@@ -11,8 +11,6 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ocamlbuild ];
 
-  createFindlibDestdir = true;
-
   configurePhase = ''
     runHook preConfigure
     ocaml setup.ml -configure --prefix $out --enable-tests
@@ -34,6 +32,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
+    mkdir -p "$OCAMLFIND_DESTDIR"
     ocaml setup.ml -install
     runHook postInstall
   '';
diff --git a/pkgs/development/ocaml-modules/curses/default.nix b/pkgs/development/ocaml-modules/curses/default.nix
index f1211ad9cdc6..595a7557b97d 100644
--- a/pkgs/development/ocaml-modules/curses/default.nix
+++ b/pkgs/development/ocaml-modules/curses/default.nix
@@ -16,7 +16,9 @@ stdenv.mkDerivation rec {
   # Fix build for recent ncurses versions
   NIX_CFLAGS_COMPILE = "-DNCURSES_INTERNALS=1";
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   postPatch = ''
     substituteInPlace curses.ml --replace "pp gcc" "pp $CC"
diff --git a/pkgs/development/ocaml-modules/dolmen/default.nix b/pkgs/development/ocaml-modules/dolmen/default.nix
index 815e1acd72ac..d70dd4dd4564 100644
--- a/pkgs/development/ocaml-modules/dolmen/default.nix
+++ b/pkgs/development/ocaml-modules/dolmen/default.nix
@@ -15,7 +15,9 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "-C" "src" ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "An OCaml library providing clean and flexible parsers for input languages";
diff --git a/pkgs/development/ocaml-modules/dolog/default.nix b/pkgs/development/ocaml-modules/dolog/default.nix
index 690823c5358a..bfe70bc833c0 100644
--- a/pkgs/development/ocaml-modules/dolog/default.nix
+++ b/pkgs/development/ocaml-modules/dolog/default.nix
@@ -12,7 +12,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ocamlbuild ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   doCheck = true;
   checkTarget = "test";
diff --git a/pkgs/development/ocaml-modules/dum/default.nix b/pkgs/development/ocaml-modules/dum/default.nix
index d8aa1f371f3b..94d6cea5641d 100644
--- a/pkgs/development/ocaml-modules/dum/default.nix
+++ b/pkgs/development/ocaml-modules/dum/default.nix
@@ -16,7 +16,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocaml findlib ];
   propagatedBuildInputs = [ easy-format ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/mjambon/dum";
diff --git a/pkgs/development/ocaml-modules/dypgen/default.nix b/pkgs/development/ocaml-modules/dypgen/default.nix
index 5b5b107b694b..affcde5e70f7 100644
--- a/pkgs/development/ocaml-modules/dypgen/default.nix
+++ b/pkgs/development/ocaml-modules/dypgen/default.nix
@@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ocaml findlib];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   buildPhase = ''
     make
diff --git a/pkgs/development/ocaml-modules/easy-format/default.nix b/pkgs/development/ocaml-modules/easy-format/default.nix
index 6a3566fda2b6..3db26ecc7e90 100644
--- a/pkgs/development/ocaml-modules/easy-format/default.nix
+++ b/pkgs/development/ocaml-modules/easy-format/default.nix
@@ -14,7 +14,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   doCheck = true;
   checkTarget = "test";
diff --git a/pkgs/development/ocaml-modules/elina/default.nix b/pkgs/development/ocaml-modules/elina/default.nix
index 4eff6c2957de..3fc119769036 100644
--- a/pkgs/development/ocaml-modules/elina/default.nix
+++ b/pkgs/development/ocaml-modules/elina/default.nix
@@ -21,7 +21,9 @@ stdenv.mkDerivation rec {
   ++ lib.optional stdenv.isDarwin "--absolute-dylibs"
   ;
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "ETH LIbrary for Numerical Analysis";
diff --git a/pkgs/development/ocaml-modules/enumerate/default.nix b/pkgs/development/ocaml-modules/enumerate/default.nix
index eb0495be797f..f0ec03d89629 100644
--- a/pkgs/development/ocaml-modules/enumerate/default.nix
+++ b/pkgs/development/ocaml-modules/enumerate/default.nix
@@ -17,7 +17,9 @@ stdenv.mkDerivation {
   buildInputs = [ ocaml findlib ocamlbuild ];
   propagatedBuildInputs = [ type_conv camlp4 ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "https://ocaml.janestreet.com/";
diff --git a/pkgs/development/ocaml-modules/erm_xml/default.nix b/pkgs/development/ocaml-modules/erm_xml/default.nix
index 56b5c9295708..5c2e20045373 100644
--- a/pkgs/development/ocaml-modules/erm_xml/default.nix
+++ b/pkgs/development/ocaml-modules/erm_xml/default.nix
@@ -16,7 +16,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ocamlbuild ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "https://github.com/hannesm/xml";
diff --git a/pkgs/development/ocaml-modules/erm_xmpp/default.nix b/pkgs/development/ocaml-modules/erm_xmpp/default.nix
index 9eaad7575ec3..ad5e1f6de6c6 100644
--- a/pkgs/development/ocaml-modules/erm_xmpp/default.nix
+++ b/pkgs/development/ocaml-modules/erm_xmpp/default.nix
@@ -28,12 +28,11 @@ stdenv.mkDerivation rec {
   '';
   installPhase = ''
     runHook preInstall
+    mkdir -p "$OCAMLFIND_DESTDIR"
     ocaml setup.ml -install
     runHook postInstall
   '';
 
-  createFindlibDestdir = true;
-
   meta = {
     homepage = "https://github.com/hannesm/xmpp";
     description = "OCaml based XMPP implementation (fork)";
diff --git a/pkgs/development/ocaml-modules/expat/0.9.nix b/pkgs/development/ocaml-modules/expat/0.9.nix
index 219b8164e7c9..11760affeef8 100644
--- a/pkgs/development/ocaml-modules/expat/0.9.nix
+++ b/pkgs/development/ocaml-modules/expat/0.9.nix
@@ -20,7 +20,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ocaml findlib ounit expat];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   patches = [ ./unittest.patch ];
 
diff --git a/pkgs/development/ocaml-modules/expat/default.nix b/pkgs/development/ocaml-modules/expat/default.nix
index 1812473e78bf..3a658224761c 100644
--- a/pkgs/development/ocaml-modules/expat/default.nix
+++ b/pkgs/development/ocaml-modules/expat/default.nix
@@ -20,7 +20,9 @@ stdenv.mkDerivation rec {
   doCheck = !lib.versionAtLeast ocaml.version "4.06";
   checkTarget = "testall";
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "OCaml wrapper for the Expat XML parsing library";
diff --git a/pkgs/development/ocaml-modules/extlib/default.nix b/pkgs/development/ocaml-modules/extlib/default.nix
index 5c7d36fcc08d..b696007ed6a7 100644
--- a/pkgs/development/ocaml-modules/extlib/default.nix
+++ b/pkgs/development/ocaml-modules/extlib/default.nix
@@ -14,7 +14,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ocaml findlib cppo ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
   dontConfigure = true;
 
   makeFlags = lib.optional minimal "minimal=1";
diff --git a/pkgs/development/ocaml-modules/fieldslib/default.nix b/pkgs/development/ocaml-modules/fieldslib/default.nix
index 4adddbfe54d2..6cf24cc67faf 100644
--- a/pkgs/development/ocaml-modules/fieldslib/default.nix
+++ b/pkgs/development/ocaml-modules/fieldslib/default.nix
@@ -17,7 +17,9 @@ stdenv.mkDerivation {
   buildInputs = [ ocaml findlib ocamlbuild ];
   propagatedBuildInputs = [ type_conv camlp4 ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = with lib; {
     homepage = "https://ocaml.janestreet.com/";
diff --git a/pkgs/development/ocaml-modules/functory/default.nix b/pkgs/development/ocaml-modules/functory/default.nix
index 2f11001874f1..53ba988b836c 100644
--- a/pkgs/development/ocaml-modules/functory/default.nix
+++ b/pkgs/development/ocaml-modules/functory/default.nix
@@ -25,7 +25,9 @@ stdenv.mkDerivation {
 
   installTargets = [ "ocamlfind-install" ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = with lib; {
     homepage = "https://www.lri.fr/~filliatr/functory/";
diff --git a/pkgs/development/ocaml-modules/gen/default.nix b/pkgs/development/ocaml-modules/gen/default.nix
index 04d1a0816606..10d489bca7af 100644
--- a/pkgs/development/ocaml-modules/gen/default.nix
+++ b/pkgs/development/ocaml-modules/gen/default.nix
@@ -21,7 +21,9 @@ stdenv.mkDerivation {
   doCheck = true;
   checkTarget = "test";
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "https://github.com/c-cube/gen";
diff --git a/pkgs/development/ocaml-modules/gtktop/default.nix b/pkgs/development/ocaml-modules/gtktop/default.nix
index e1afefc6a79f..125cc53c3589 100644
--- a/pkgs/development/ocaml-modules/gtktop/default.nix
+++ b/pkgs/development/ocaml-modules/gtktop/default.nix
@@ -17,7 +17,9 @@ stdenv.mkDerivation {
   buildInputs = [ ocaml camlp4 findlib ];
   propagatedBuildInputs = [ lablgtk-extras ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "http://zoggy.github.io/gtktop/";
diff --git a/pkgs/development/ocaml-modules/higlo/default.nix b/pkgs/development/ocaml-modules/higlo/default.nix
index 3c4b7a37f99e..889295112f27 100644
--- a/pkgs/development/ocaml-modules/higlo/default.nix
+++ b/pkgs/development/ocaml-modules/higlo/default.nix
@@ -13,7 +13,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocaml findlib ];
   propagatedBuildInputs = [ xtmpl ulex ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   patches = ./install.patch;
 
diff --git a/pkgs/development/ocaml-modules/inifiles/default.nix b/pkgs/development/ocaml-modules/inifiles/default.nix
index ad9bd3e2dc71..62a00caefbc2 100644
--- a/pkgs/development/ocaml-modules/inifiles/default.nix
+++ b/pkgs/development/ocaml-modules/inifiles/default.nix
@@ -18,7 +18,9 @@ stdenv.mkDerivation {
 
   buildFlags = [ "all" "opt" ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "A small OCaml library to read and write .ini files";
diff --git a/pkgs/development/ocaml-modules/inotify/default.nix b/pkgs/development/ocaml-modules/inotify/default.nix
index 8910b720a847..3d2a76d76dca 100644
--- a/pkgs/development/ocaml-modules/inotify/default.nix
+++ b/pkgs/development/ocaml-modules/inotify/default.nix
@@ -32,7 +32,9 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkTarget = "test";
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "Bindings for Linux’s filesystem monitoring interface, inotify";
diff --git a/pkgs/development/ocaml-modules/iri/default.nix b/pkgs/development/ocaml-modules/iri/default.nix
index 0845e4c1841e..4c0f53f109b1 100644
--- a/pkgs/development/ocaml-modules/iri/default.nix
+++ b/pkgs/development/ocaml-modules/iri/default.nix
@@ -22,7 +22,9 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ sedlex uunf uutf ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "IRI (RFC3987) native OCaml implementation";
diff --git a/pkgs/development/ocaml-modules/iso8601/default.nix b/pkgs/development/ocaml-modules/iso8601/default.nix
index d1b55609bc4a..3bca6034d5c8 100644
--- a/pkgs/development/ocaml-modules/iso8601/default.nix
+++ b/pkgs/development/ocaml-modules/iso8601/default.nix
@@ -11,7 +11,9 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [ ocaml findlib ocamlbuild ];
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "https://ocaml-community.github.io/ISO8601.ml/";
diff --git a/pkgs/development/ocaml-modules/javalib/default.nix b/pkgs/development/ocaml-modules/javalib/default.nix
index d158e4216ab4..675c905203e0 100644
--- a/pkgs/development/ocaml-modules/javalib/default.nix
+++ b/pkgs/development/ocaml-modules/javalib/default.nix
@@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
 
   patches = [ ./configure.sh.patch ./Makefile.config.example.patch ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   preConfigure = "patchShebangs ./configure.sh";
 
diff --git a/pkgs/development/ocaml-modules/lablgl/default.nix b/pkgs/development/ocaml-modules/lablgl/default.nix
index 3d57c4e40ed6..a4ca15f2e813 100644
--- a/pkgs/development/ocaml-modules/lablgl/default.nix
+++ b/pkgs/development/ocaml-modules/lablgl/default.nix
@@ -27,7 +27,9 @@ stdenv.mkDerivation rec {
       --subst-var-by XINCLUDES ""
   '';
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   buildFlags = [ "lib" "libopt" "glut" "glutopt" ];
 
diff --git a/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix b/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix
index 70cc88d21166..4f94257468af 100644
--- a/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix
+++ b/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix
@@ -10,7 +10,9 @@ stdenv.mkDerivation {
   buildInputs = [ ocaml findlib camlp4 ];
   propagatedBuildInputs = [ config-file lablgtk xmlm ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     platforms = ocaml.meta.platforms or [];
diff --git a/pkgs/development/ocaml-modules/lablgtk-extras/default.nix b/pkgs/development/ocaml-modules/lablgtk-extras/default.nix
index 3cd13b2c4d6c..ebaaebea2711 100644
--- a/pkgs/development/ocaml-modules/lablgtk-extras/default.nix
+++ b/pkgs/development/ocaml-modules/lablgtk-extras/default.nix
@@ -15,7 +15,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocaml findlib camlp4 ];
   propagatedBuildInputs = [ config-file lablgtk xmlm ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     platforms = ocaml.meta.platforms or [];
diff --git a/pkgs/development/ocaml-modules/labltk/default.nix b/pkgs/development/ocaml-modules/labltk/default.nix
index 5a6daa54de39..0b234e0fd079 100644
--- a/pkgs/development/ocaml-modules/labltk/default.nix
+++ b/pkgs/development/ocaml-modules/labltk/default.nix
@@ -54,7 +54,9 @@ stdenv.mkDerivation rec {
 
   buildFlags = [ "all" "opt" ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   postInstall = ''
     mkdir -p $OCAMLFIND_DESTDIR/stublibs
diff --git a/pkgs/development/ocaml-modules/lwt_react/default.nix b/pkgs/development/ocaml-modules/lwt_react/default.nix
index 5513935133e8..6a107307ee84 100644
--- a/pkgs/development/ocaml-modules/lwt_react/default.nix
+++ b/pkgs/development/ocaml-modules/lwt_react/default.nix
@@ -12,7 +12,9 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ lwt react ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "Helpers for using React with Lwt";
diff --git a/pkgs/development/ocaml-modules/macaque/default.nix b/pkgs/development/ocaml-modules/macaque/default.nix
index 61ee7ebfe9c5..91624acab2c3 100644
--- a/pkgs/development/ocaml-modules/macaque/default.nix
+++ b/pkgs/development/ocaml-modules/macaque/default.nix
@@ -10,7 +10,9 @@ stdenv.mkDerivation {
   buildInputs = [ ocaml findlib ocamlbuild camlp4 ];
   propagatedBuildInputs = [ pgocaml ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = with lib; {
     description = "Macros for Caml Queries";
diff --git a/pkgs/development/ocaml-modules/magick/default.nix b/pkgs/development/ocaml-modules/magick/default.nix
index 016c059573b0..be5df8adb0d5 100644
--- a/pkgs/development/ocaml-modules/magick/default.nix
+++ b/pkgs/development/ocaml-modules/magick/default.nix
@@ -14,7 +14,9 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ which pkg-config ];
   buildInputs = [ ocaml findlib imagemagick ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   preConfigure = "substituteInPlace Makefile --replace gcc $CC";
 
diff --git a/pkgs/development/ocaml-modules/mlgmp/default.nix b/pkgs/development/ocaml-modules/mlgmp/default.nix
index ffd78150689a..684dcb0bb348 100644
--- a/pkgs/development/ocaml-modules/mlgmp/default.nix
+++ b/pkgs/development/ocaml-modules/mlgmp/default.nix
@@ -23,7 +23,9 @@ stdenv.mkDerivation rec {
   preConfigure = "make clean";
   buildInputs = [ocaml findlib gmp mpfr ncurses];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   propagatedbuildInputs = [gmp mpfr ncurses];
 
diff --git a/pkgs/development/ocaml-modules/mysql/default.nix b/pkgs/development/ocaml-modules/mysql/default.nix
index 6ccdfa9cf81c..d98f9087ef6c 100644
--- a/pkgs/development/ocaml-modules/mysql/default.nix
+++ b/pkgs/development/ocaml-modules/mysql/default.nix
@@ -24,7 +24,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ocaml findlib ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   propagatedBuildInputs = [ libmysqlclient ];
 
diff --git a/pkgs/development/ocaml-modules/num/default.nix b/pkgs/development/ocaml-modules/num/default.nix
index e2c7b439c69e..a2b0be70493e 100644
--- a/pkgs/development/ocaml-modules/num/default.nix
+++ b/pkgs/development/ocaml-modules/num/default.nix
@@ -19,8 +19,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ ocaml findlib ];
   buildInputs = [ ocaml findlib ];
 
-  createFindlibDestdir = true;
-
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "Legacy Num library for arbitrary-precision integer and rational arithmetic";
diff --git a/pkgs/development/ocaml-modules/ocaml-cairo/default.nix b/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
index 7d2960fc5a66..6e42c9ea69d1 100644
--- a/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
@@ -23,7 +23,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocaml automake gnum4 autoconf
                   findlib freetype lablgtk cairo gdk-pixbuf gtk2 pango ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
  preConfigure = ''
    aclocal -I support
diff --git a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
index 5c40e52b9e50..99eca16d3694 100644
--- a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
@@ -17,7 +17,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ocaml ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/development/ocaml-modules/ocaml-text/default.nix b/pkgs/development/ocaml-modules/ocaml-text/default.nix
index e5dc3dd54d34..4fab3b2babd1 100644
--- a/pkgs/development/ocaml-modules/ocaml-text/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-text/default.nix
@@ -13,7 +13,9 @@ stdenv.mkDerivation rec {
 
   configurePhase = "iconv_prefix=${libiconv} ocaml setup.ml -configure";
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/ocamlnat/default.nix b/pkgs/development/ocaml-modules/ocamlnat/default.nix
index f8d20b7124bc..44684ed9e2bf 100644
--- a/pkgs/development/ocaml-modules/ocamlnat/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlnat/default.nix
@@ -20,7 +20,9 @@ stdenv.mkDerivation rec {
 
   checkTarget = "test";
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "OCaml native toplevel";
diff --git a/pkgs/development/ocaml-modules/ocamlnet/default.nix b/pkgs/development/ocaml-modules/ocamlnet/default.nix
index bdbbf1d8c67f..f011e33cd035 100644
--- a/pkgs/development/ocaml-modules/ocamlnet/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlnet/default.nix
@@ -18,7 +18,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config which ];
   buildInputs = [ ncurses ocaml findlib ocaml_pcre camlzip gnutls nettle ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   dontAddPrefix = true;
 
diff --git a/pkgs/development/ocaml-modules/ocamlsdl/default.nix b/pkgs/development/ocaml-modules/ocamlsdl/default.nix
index 7c782b5268fd..d1f5f138940c 100644
--- a/pkgs/development/ocaml-modules/ocamlsdl/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlsdl/default.nix
@@ -21,7 +21,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ocaml findlib SDL SDL_image SDL_mixer SDL_ttf SDL_gfx lablgl];
 
   propagatedBuildInputs = [ SDL SDL_image SDL_mixer SDL_ttf SDL_gfx pkg-config ];
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "http://ocamlsdl.sourceforge.net/";
diff --git a/pkgs/development/ocaml-modules/ocf/default.nix b/pkgs/development/ocaml-modules/ocf/default.nix
index ee14a83d57ce..b443560075a2 100644
--- a/pkgs/development/ocaml-modules/ocf/default.nix
+++ b/pkgs/development/ocaml-modules/ocf/default.nix
@@ -17,7 +17,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocaml findlib ppx_tools ];
   propagatedBuildInputs = [ yojson ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   dontStrip = true;
 
diff --git a/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix b/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
index be217812834f..49ef83f2b5b3 100644
--- a/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
+++ b/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
@@ -15,10 +15,12 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ ocaml findlib astring pprint ];
-  createFindlibDestdir = true;
 
   installFlags = [ "BINDIR=$(out)/bin" ];
-  preInstall = "mkdir -p $out/bin";
+  preInstall = ''
+    mkdir -p $out/bin
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "A simple tool and library to embed files and directories inside OCaml executables";
diff --git a/pkgs/development/ocaml-modules/ocplib-simplex/default.nix b/pkgs/development/ocaml-modules/ocplib-simplex/default.nix
index 8435d1c5e516..e01e637dec44 100644
--- a/pkgs/development/ocaml-modules/ocplib-simplex/default.nix
+++ b/pkgs/development/ocaml-modules/ocplib-simplex/default.nix
@@ -20,7 +20,9 @@ stdenv.mkDerivation {
 
   installFlags = [ "LIBDIR=$(OCAMLFIND_DESTDIR)" ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "An OCaml library implementing a simplex algorithm, in a functional style, for solving systems of linear inequalities";
diff --git a/pkgs/development/ocaml-modules/ocsigen-deriving/default.nix b/pkgs/development/ocaml-modules/ocsigen-deriving/default.nix
index 1feb3ecae714..34e14e7a2fac 100644
--- a/pkgs/development/ocaml-modules/ocsigen-deriving/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-deriving/default.nix
@@ -27,7 +27,9 @@ stdenv.mkDerivation {
   buildInputs = [ ocaml findlib ocamlbuild oasis ocaml_optcomp camlp4 ]
   ++ (param.buildInputs or []);
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta =  {
     homepage = "https://github.com/ocsigen/deriving";
diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index aac8b27955b5..12c1cf2098f6 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -34,7 +34,9 @@ stdenv.mkDerivation rec {
 
   dontAddPrefix = true;
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   postFixup =
   ''
diff --git a/pkgs/development/ocaml-modules/ocsigen-start/default.nix b/pkgs/development/ocaml-modules/ocsigen-start/default.nix
index 26d5d10acbbf..56c198d20b30 100644
--- a/pkgs/development/ocaml-modules/ocsigen-start/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-start/default.nix
@@ -16,7 +16,9 @@ stdenv.mkDerivation rec {
   substituteInPlace "src/os_db.ml" --replace "citext" "text"
   '';
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   src = fetchFromGitHub {
     owner = "ocsigen";
diff --git a/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix b/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix
index eccdcf80d7cc..d3b3d6cb4eee 100644
--- a/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
  installPhase =
   ''
     export OCAMLPATH=$out/lib/ocaml/${ocaml.version}/site-lib/:$OCAMLPATH
+    mkdir -p "$OCAMLFIND_DESTDIR"
     make install
     opaline -prefix $out
   '';
@@ -24,8 +25,6 @@ stdenv.mkDerivation rec {
     sha256 = "0jan5779nc0jf993hmvfii15ralcs20sm4mcnqwqrnhjbq6f6zpk";
   };
 
-  createFindlibDestdir = true;
-
   meta = {
     homepage = "http://ocsigen.org/ocsigen-toolkit/";
     description = " User interface widgets for Ocsigen applications";
diff --git a/pkgs/development/ocaml-modules/ocurl/default.nix b/pkgs/development/ocaml-modules/ocurl/default.nix
index 83668b30cecd..9ba57c8f7ed3 100644
--- a/pkgs/development/ocaml-modules/ocurl/default.nix
+++ b/pkgs/development/ocaml-modules/ocurl/default.nix
@@ -13,7 +13,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ pkg-config ocaml findlib ncurses ];
   propagatedBuildInputs = [ curl lwt ];
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
   meta = {
     description = "OCaml bindings to libcurl";
     license = lib.licenses.mit;
diff --git a/pkgs/development/ocaml-modules/odn/default.nix b/pkgs/development/ocaml-modules/odn/default.nix
index 7701128061f8..98b4b0d50dc7 100644
--- a/pkgs/development/ocaml-modules/odn/default.nix
+++ b/pkgs/development/ocaml-modules/odn/default.nix
@@ -14,8 +14,6 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ocamlbuild type_conv ounit camlp4 ];
 
-  createFindlibDestdir = true;
-
   configurePhase = ''
     runHook preConfigure
     ocaml setup.ml -configure
@@ -28,6 +26,7 @@ stdenv.mkDerivation {
   '';
   installPhase = ''
     runHook preInstall
+    mkdir -p "$OCAMLFIND_DESTDIR"
     ocaml setup.ml -install
     runHook postInstall
   '';
diff --git a/pkgs/development/ocaml-modules/omd/default.nix b/pkgs/development/ocaml-modules/omd/default.nix
index 8e5b4a23ce32..7b20be6463c9 100644
--- a/pkgs/development/ocaml-modules/omd/default.nix
+++ b/pkgs/development/ocaml-modules/omd/default.nix
@@ -9,7 +9,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ocamlbuild ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   configurePhase = "ocaml setup.ml -configure --prefix $out";
 
diff --git a/pkgs/development/ocaml-modules/optcomp/default.nix b/pkgs/development/ocaml-modules/optcomp/default.nix
index b78d070962e7..4d6ad89c76df 100644
--- a/pkgs/development/ocaml-modules/optcomp/default.nix
+++ b/pkgs/development/ocaml-modules/optcomp/default.nix
@@ -15,8 +15,6 @@ stdenv.mkDerivation {
     })
   ;
 
-  createFindlibDestdir = true;
-
   buildInputs = [ ocaml findlib ocamlbuild camlp4 ];
 
   configurePhase = ''
@@ -29,6 +27,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     mkdir -p $out/bin
+    mkdir -p "$OCAMLFIND_DESTDIR"
     cp _build/src/optcomp_o.native $out/bin/optcomp-o
     cp _build/src/optcomp_r.native $out/bin/optcomp-r
     ocamlfind install optcomp META _build/src/optcomp.{a,cma,cmxa,cmxs} _build/src/pa_optcomp.{cmi,cmx,mli}
diff --git a/pkgs/development/ocaml-modules/ounit/default.nix b/pkgs/development/ocaml-modules/ounit/default.nix
index 2f4a4f0437a2..96e653fdadd3 100644
--- a/pkgs/development/ocaml-modules/ounit/default.nix
+++ b/pkgs/development/ocaml-modules/ounit/default.nix
@@ -9,7 +9,9 @@ stdenv.mkDerivation {
 
   phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   installTargets = "install-ounit version='${ounit2.version}'";
 
diff --git a/pkgs/development/ocaml-modules/piqi-ocaml/default.nix b/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
index 7203f3702850..6c78dee1d9cf 100644
--- a/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
+++ b/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
@@ -14,9 +14,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ocaml findlib piqi stdlib-shims ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
-  installPhase = "DESTDIR=$out make install";
+  installFlags = [ "DESTDIR=${placeholder "out"}" ];
 
   meta = with lib; {
     homepage = "http://piqi.org";
diff --git a/pkgs/development/ocaml-modules/piqi/default.nix b/pkgs/development/ocaml-modules/piqi/default.nix
index d7bc4b55b452..23e4f352b4d1 100644
--- a/pkgs/development/ocaml-modules/piqi/default.nix
+++ b/pkgs/development/ocaml-modules/piqi/default.nix
@@ -17,14 +17,13 @@ stdenv.mkDerivation rec {
 
   patches = [ ./no-ocamlpath-override.patch ];
 
-  createFindlibDestdir = true;
-
   buildPhase = ''
     make
     make -C piqilib piqilib.cma
   '';
 
   installPhase = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
     make install;
     make ocaml-install;
   '';
diff --git a/pkgs/development/ocaml-modules/pprint/default.nix b/pkgs/development/ocaml-modules/pprint/default.nix
index 0cdde114709c..8a5bb942a009 100644
--- a/pkgs/development/ocaml-modules/pprint/default.nix
+++ b/pkgs/development/ocaml-modules/pprint/default.nix
@@ -23,7 +23,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ocamlbuild ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   dontBuild = true;
   installFlags = [ "-C" "src" ];
diff --git a/pkgs/development/ocaml-modules/ppx_tools/default.nix b/pkgs/development/ocaml-modules/ppx_tools/default.nix
index 8097c9145e48..f1a1ef828222 100644
--- a/pkgs/development/ocaml-modules/ppx_tools/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_tools/default.nix
@@ -64,7 +64,9 @@ else
     nativeBuildInputs = [ ocaml findlib ];
     buildInputs = [ ocaml findlib ];
 
-    createFindlibDestdir = true;
+    preInstall = ''
+      mkdir -p "$OCAMLFIND_DESTDIR"
+    '';
 
     dontStrip = true;
 
diff --git a/pkgs/development/ocaml-modules/process/default.nix b/pkgs/development/ocaml-modules/process/default.nix
index 34ca51f07392..be7703b2da4d 100644
--- a/pkgs/development/ocaml-modules/process/default.nix
+++ b/pkgs/development/ocaml-modules/process/default.nix
@@ -13,7 +13,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ocaml findlib ocamlbuild ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     description = "Easy process control in OCaml";
diff --git a/pkgs/development/ocaml-modules/pycaml/default.nix b/pkgs/development/ocaml-modules/pycaml/default.nix
index 04304e6499c5..40e4a0183bb1 100644
--- a/pkgs/development/ocaml-modules/pycaml/default.nix
+++ b/pkgs/development/ocaml-modules/pycaml/default.nix
@@ -27,7 +27,9 @@ stdenv.mkDerivation {
   patches = [ "../debian/patches/*.patch" ];
 
   buildInputs = [ ncurses ocaml findlib python ocaml_make ];
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   # the Makefile is not shipped with an install target, hence we do it ourselves.
   installPhase = ''
diff --git a/pkgs/development/ocaml-modules/sawja/default.nix b/pkgs/development/ocaml-modules/sawja/default.nix
index 68a8731201d6..757bf71c9a3d 100644
--- a/pkgs/development/ocaml-modules/sawja/default.nix
+++ b/pkgs/development/ocaml-modules/sawja/default.nix
@@ -25,7 +25,9 @@ stdenv.mkDerivation {
 
   patches = [ ./configure.sh.patch ./Makefile.config.example.patch ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   preConfigure = "patchShebangs ./configure.sh";
 
diff --git a/pkgs/development/ocaml-modules/sedlex/default.nix b/pkgs/development/ocaml-modules/sedlex/default.nix
index 3a9f87bd93ab..b72e2bf4c522 100644
--- a/pkgs/development/ocaml-modules/sedlex/default.nix
+++ b/pkgs/development/ocaml-modules/sedlex/default.nix
@@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
 
   buildFlags = [ "all" "opt" ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   dontStrip = true;
 
diff --git a/pkgs/development/ocaml-modules/seq/default.nix b/pkgs/development/ocaml-modules/seq/default.nix
index aa0546dd390b..569778e0b4e5 100644
--- a/pkgs/development/ocaml-modules/seq/default.nix
+++ b/pkgs/development/ocaml-modules/seq/default.nix
@@ -22,7 +22,9 @@ stdenv.mkDerivation ({
 
   buildInputs = [ ocaml findlib ocamlbuild ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta.description = "Compatibility package for OCaml’s standard iterator type starting from 4.07";
 
diff --git a/pkgs/development/ocaml-modules/sodium/default.nix b/pkgs/development/ocaml-modules/sodium/default.nix
index dc090e91743f..94c06ae9f1e7 100644
--- a/pkgs/development/ocaml-modules/sodium/default.nix
+++ b/pkgs/development/ocaml-modules/sodium/default.nix
@@ -23,7 +23,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocaml findlib ocamlbuild ];
   propagatedBuildInputs = [ ctypes libsodium ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   hardeningDisable = lib.optional stdenv.isDarwin "strictoverflow";
 
diff --git a/pkgs/development/ocaml-modules/sosa/default.nix b/pkgs/development/ocaml-modules/sosa/default.nix
index 3687f2be9974..0836b6a48617 100644
--- a/pkgs/development/ocaml-modules/sosa/default.nix
+++ b/pkgs/development/ocaml-modules/sosa/default.nix
@@ -21,7 +21,9 @@ stdenv.mkDerivation rec {
 
   buildPhase = "make build";
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   doCheck = true;
 
diff --git a/pkgs/development/ocaml-modules/sqlite3EZ/default.nix b/pkgs/development/ocaml-modules/sqlite3EZ/default.nix
index b6a5dc5ecaad..abe33e68a2ad 100644
--- a/pkgs/development/ocaml-modules/sqlite3EZ/default.nix
+++ b/pkgs/development/ocaml-modules/sqlite3EZ/default.nix
@@ -18,7 +18,9 @@ stdenv.mkDerivation {
 
   propagatedBuildInputs = [ ocaml_sqlite3 ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/mlin/ocaml-sqlite3EZ";
diff --git a/pkgs/development/ocaml-modules/syslog/default.nix b/pkgs/development/ocaml-modules/syslog/default.nix
index c97f1225663e..532b33ba4f5b 100644
--- a/pkgs/development/ocaml-modules/syslog/default.nix
+++ b/pkgs/development/ocaml-modules/syslog/default.nix
@@ -17,7 +17,9 @@ stdenv.mkDerivation rec {
 
   buildFlags = [ "all" "opt" ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/rixed/ocaml-syslog";
diff --git a/pkgs/development/ocaml-modules/type_conv/108.08.00.nix b/pkgs/development/ocaml-modules/type_conv/108.08.00.nix
index 72e4fcbb35f1..11c79768728b 100644
--- a/pkgs/development/ocaml-modules/type_conv/108.08.00.nix
+++ b/pkgs/development/ocaml-modules/type_conv/108.08.00.nix
@@ -14,7 +14,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ocaml findlib camlp4];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = with lib; {
     homepage = "https://ocaml.janestreet.com/";
diff --git a/pkgs/development/ocaml-modules/type_conv/109.60.01.nix b/pkgs/development/ocaml-modules/type_conv/109.60.01.nix
index e41e9b188fc8..a47b11d9780e 100644
--- a/pkgs/development/ocaml-modules/type_conv/109.60.01.nix
+++ b/pkgs/development/ocaml-modules/type_conv/109.60.01.nix
@@ -14,7 +14,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ocaml findlib camlp4];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   meta = {
     homepage = "http://forge.ocamlcore.org/projects/type-conv/";
diff --git a/pkgs/development/ocaml-modules/ulex/default.nix b/pkgs/development/ocaml-modules/ulex/default.nix
index f1ada5d09981..60b7ce81417d 100644
--- a/pkgs/development/ocaml-modules/ulex/default.nix
+++ b/pkgs/development/ocaml-modules/ulex/default.nix
@@ -23,7 +23,9 @@ stdenv.mkDerivation rec {
     inherit (param) sha256;
   };
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   buildInputs = [ ocaml findlib ocamlbuild ];
   propagatedBuildInputs = [ camlp4 ];
diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
index c89449264889..110d9f959231 100644
--- a/pkgs/development/ocaml-modules/wasm/default.nix
+++ b/pkgs/development/ocaml-modules/wasm/default.nix
@@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "-C" "interpreter" ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   postInstall = ''
     mkdir $out/bin
diff --git a/pkgs/development/ocaml-modules/xml-light/default.nix b/pkgs/development/ocaml-modules/xml-light/default.nix
index 9c938431188d..89884427a29d 100644
--- a/pkgs/development/ocaml-modules/xml-light/default.nix
+++ b/pkgs/development/ocaml-modules/xml-light/default.nix
@@ -13,8 +13,6 @@ stdenv.mkDerivation {
 
   buildInputs = [ ocaml findlib ];
 
-  createFindlibDestdir = true;
-
   buildPhase = ''
     runHook preBuild
     make all
@@ -24,6 +22,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
+    mkdir -p "$OCAMLFIND_DESTDIR"
     make install_ocamlfind
     mkdir -p $out/share
     cp -vai doc $out/share/
diff --git a/pkgs/development/ocaml-modules/xtmpl/default.nix b/pkgs/development/ocaml-modules/xtmpl/default.nix
index f1c1f15dc72d..7c4b9f7363d9 100644
--- a/pkgs/development/ocaml-modules/xtmpl/default.nix
+++ b/pkgs/development/ocaml-modules/xtmpl/default.nix
@@ -25,7 +25,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocaml findlib ppx_tools js_of_ocaml js_of_ocaml-ppx ];
   propagatedBuildInputs = [ iri re ];
 
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p "$OCAMLFIND_DESTDIR"
+  '';
 
   dontStrip = true;
 
diff --git a/pkgs/development/tools/ocaml/oasis/default.nix b/pkgs/development/tools/ocaml/oasis/default.nix
index 10c7bf63aa41..4a2b1d8574e1 100644
--- a/pkgs/development/tools/ocaml/oasis/default.nix
+++ b/pkgs/development/tools/ocaml/oasis/default.nix
@@ -11,8 +11,6 @@ stdenv.mkDerivation {
     sha256 = "13ah03pbcvrjv5lmx971hvkm9rvbvimska5wmjfvgvd20ca0gn8w";
   };
 
-  createFindlibDestdir = true;
-
   buildInputs =
     [
       ocaml findlib ocamlbuild ocamlmod ocamlify
@@ -30,6 +28,7 @@ stdenv.mkDerivation {
   '';
   installPhase = ''
     runHook preInstall
+    mkdir -p "$OCAMLFIND_DESTDIR"
     ocaml setup.ml -install
     runHook postInstall
   '';
diff --git a/pkgs/development/tools/ocaml/ocamlscript/default.nix b/pkgs/development/tools/ocaml/ocamlscript/default.nix
index 82a495b733b5..3956eb70ed3b 100644
--- a/pkgs/development/tools/ocaml/ocamlscript/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlscript/default.nix
@@ -14,8 +14,10 @@ stdenv.mkDerivation rec {
   buildFlags = [ "PREFIX=$(out)" ];
   installFlags = [ "PREFIX=$(out)" ];
 
-  preInstall = "mkdir $out/bin";
-  createFindlibDestdir = true;
+  preInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $OCAMLFIND_DESTDIR
+  '';
 
   meta = with lib; {
     homepage = "http://martin.jambon.free.fr/ocamlscript.html";
