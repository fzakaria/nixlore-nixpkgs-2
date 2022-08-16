From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: don't set phases
Date: Tue, 16 Aug 2022 05:45:53 +0000
Message-ID: <186899.patch.0f337f82a97d@nixpkgs.nixlore.dev>
In-Reply-To: <186899@nixpkgs.nixlore.dev>
References: <186899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186899/commits/0f337f82a97d5438a585167700a9bb639e557cc9
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/nix-generate-from-cpan.nix      |  4 +---
 nixos/modules/services/amqp/activemq/default.nix    |  3 +--
 nixos/tests/common/acme/server/generate-certs.nix   |  5 +----
 pkgs/applications/misc/kdbplus/default.nix          |  1 -
 pkgs/applications/networking/misc/zammad/update.nix |  3 +--
 pkgs/applications/office/ib/tws/default.nix         |  2 --
 pkgs/applications/office/moneyplex/default.nix      |  2 --
 pkgs/applications/science/math/mathematica/10.nix   | 10 ++++++++--
 pkgs/applications/science/math/mathematica/11.nix   | 10 ++++++++--
 pkgs/applications/science/math/mathematica/9.nix    | 10 ++++++++--
 pkgs/build-support/fetchmavenartifact/default.nix   |  5 ++++-
 pkgs/data/misc/colemak-dh/default.nix               |  2 --
 pkgs/development/tools/neoload/default.nix          |  1 -
 pkgs/games/vessel/default.nix                       |  1 -
 pkgs/games/worldofgoo/default.nix                   |  1 -
 15 files changed, 32 insertions(+), 28 deletions(-)

diff --git a/maintainers/scripts/nix-generate-from-cpan.nix b/maintainers/scripts/nix-generate-from-cpan.nix
index fecca7f0c737..4de827f13d34 100644
--- a/maintainers/scripts/nix-generate-from-cpan.nix
+++ b/maintainers/scripts/nix-generate-from-cpan.nix
@@ -7,9 +7,7 @@ stdenv.mkDerivation {
     makeWrapper perl GetoptLongDescriptive CPANPLUS Readonly LogLog4perl
   ];
 
-  phases = [ "installPhase" ];
-
-  installPhase =
+  buildCommand =
     ''
       mkdir -p $out/bin
       cp ${./nix-generate-from-cpan.pl} $out/bin/nix-generate-from-cpan
diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
index bd37fe3b5574..d79bec7c05f3 100644
--- a/nixos/modules/services/amqp/activemq/default.nix
+++ b/nixos/modules/services/amqp/activemq/default.nix
@@ -9,9 +9,8 @@ let
 
   activemqBroker = stdenv.mkDerivation {
     name = "activemq-broker";
-    phases = [ "installPhase" ];
     buildInputs = [ jdk ];
-    installPhase = ''
+    buildCommand = ''
       mkdir -p $out/lib
       source ${activemq}/lib/classpath.env
       export CLASSPATH
diff --git a/nixos/tests/common/acme/server/generate-certs.nix b/nixos/tests/common/acme/server/generate-certs.nix
index cd8fe0dffca1..db5cc0d9e8f6 100644
--- a/nixos/tests/common/acme/server/generate-certs.nix
+++ b/nixos/tests/common/acme/server/generate-certs.nix
@@ -11,16 +11,13 @@ let
 in mkDerivation {
   name = "test-certs";
   buildInputs = [ minica ];
-  phases = [ "buildPhase" "installPhase" ];
 
-  buildPhase = ''
+  buildCommand = ''
     minica \
       --ca-key ca.key.pem \
       --ca-cert ca.cert.pem \
       --domains ${domain}
-  '';
 
-  installPhase = ''
     mkdir -p $out
     mv ca.*.pem $out/
     mv ${domain}/key.pem $out/${domain}.key.pem
diff --git a/pkgs/applications/misc/kdbplus/default.nix b/pkgs/applications/misc/kdbplus/default.nix
index 05d1c98e56ac..dcefa246c6dd 100644
--- a/pkgs/applications/misc/kdbplus/default.nix
+++ b/pkgs/applications/misc/kdbplus/default.nix
@@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
   dontStrip = true;
   nativeBuildInputs = [ unzip ];
 
-  phases = "unpackPhase installPhase";
   unpackPhase = "mkdir ${pname}-${version} && cd ${pname}-${version} && unzip -qq ${src}";
   installPhase = ''
     mkdir -p $out/bin $out/libexec
diff --git a/pkgs/applications/networking/misc/zammad/update.nix b/pkgs/applications/networking/misc/zammad/update.nix
index 49e676d13f39..4ab5a3d524c7 100644
--- a/pkgs/applications/networking/misc/zammad/update.nix
+++ b/pkgs/applications/networking/misc/zammad/update.nix
@@ -11,13 +11,12 @@
 
 stdenv.mkDerivation rec {
   name = "zammad-update-script";
-  installPhase = ''
+  buildCommand = ''
     mkdir -p $out/bin
     cp ${./update.sh} $out/bin/update.sh
     patchShebangs $out/bin/update.sh
     wrapProgram $out/bin/update.sh --prefix PATH : ${lib.makeBinPath buildInputs}
   '';
-  phases = [ "installPhase" ];
 
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [
diff --git a/pkgs/applications/office/ib/tws/default.nix b/pkgs/applications/office/ib/tws/default.nix
index 24c8cafcdda5..3b267d79f39f 100644
--- a/pkgs/applications/office/ib/tws/default.nix
+++ b/pkgs/applications/office/ib/tws/default.nix
@@ -16,8 +16,6 @@ stdenv.mkDerivation rec {
     sha256 = "1a2jiwwnr5g3xfba1a89c257bdbnq4zglri8hz021vk7f6s4rlrf";
   };
 
-  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
-
   buildInputs = [ jdk ];
 
   buildPhase = ''
diff --git a/pkgs/applications/office/moneyplex/default.nix b/pkgs/applications/office/moneyplex/default.nix
index 08d926a6d5e2..8eb337ae3f93 100644
--- a/pkgs/applications/office/moneyplex/default.nix
+++ b/pkgs/applications/office/moneyplex/default.nix
@@ -27,8 +27,6 @@ stdenv.mkDerivation {
                   else throw "moneyplex requires i686-linux or x86_64-linux");
 
 
-  phases = [ "unpackPhase" "installPhase" "postInstall" ];
-
   buildInputs = [ ];
 
   installPhase =
diff --git a/pkgs/applications/science/math/mathematica/10.nix b/pkgs/applications/science/math/mathematica/10.nix
index d1397d228df0..5b98118e8d83 100644
--- a/pkgs/applications/science/math/mathematica/10.nix
+++ b/pkgs/applications/science/math/mathematica/10.nix
@@ -74,23 +74,29 @@ stdenv.mkDerivation rec {
     + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux")
       (":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs);
 
-  phases = "unpackPhase installPhase fixupPhase";
-
   unpackPhase = ''
+    runHook preUnpack
+
     echo "=== Extracting makeself archive ==="
     # find offset from file
     offset=$(${stdenv.shell} -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
     dd if="$src" ibs=$offset skip=1 | tar -xf -
     cd Unix
+
+    runHook postUnpack
   '';
 
   installPhase = ''
+    runHook preInstall
+
     cd Installer
     # don't restrict PATH, that has already been done
     sed -i -e 's/^PATH=/# PATH=/' MathInstaller
 
     echo "=== Running MathInstaller ==="
     ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/Mathematica -platforms=${platform} -silent
+
+    runHook postInstall
   '';
 
   preFixup = ''
diff --git a/pkgs/applications/science/math/mathematica/11.nix b/pkgs/applications/science/math/mathematica/11.nix
index 50f2644a10b7..43ba71675c92 100644
--- a/pkgs/applications/science/math/mathematica/11.nix
+++ b/pkgs/applications/science/math/mathematica/11.nix
@@ -75,17 +75,21 @@ stdenv.mkDerivation rec {
     + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux")
       (":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs);
 
-  phases = "unpackPhase installPhase fixupPhase";
-
   unpackPhase = ''
+    runHook preUnpack
+
     echo "=== Extracting makeself archive ==="
     # find offset from file
     offset=$(${stdenv.shell} -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
     dd if="$src" ibs=$offset skip=1 | tar -xf -
     cd Unix
+
+    runHook postUnpack
   '';
 
   installPhase = ''
+    runHook preInstall
+
     cd Installer
     # don't restrict PATH, that has already been done
     sed -i -e 's/^PATH=/# PATH=/' MathInstaller
@@ -105,6 +109,8 @@ stdenv.mkDerivation rec {
       line=$(grep -n QT_PLUGIN_PATH $path | sed 's/:.*//')
       sed -i -e "$line iexport QT_XKB_CONFIG_ROOT=\"${xkeyboard_config}/share/X11/xkb\"" $path
     done
+
+    runHook postInstall
   '';
 
   preFixup = ''
diff --git a/pkgs/applications/science/math/mathematica/9.nix b/pkgs/applications/science/math/mathematica/9.nix
index c3d74d8a0027..ec4f2abe57c4 100644
--- a/pkgs/applications/science/math/mathematica/9.nix
+++ b/pkgs/applications/science/math/mathematica/9.nix
@@ -64,23 +64,29 @@ stdenv.mkDerivation rec {
     + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux")
     (":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs);
 
-  phases = "unpackPhase installPhase fixupPhase";
-
   unpackPhase = ''
+    runHook preUnpack
+
     echo "=== Extracting makeself archive ==="
     # find offset from file
     offset=$(${stdenv.shell} -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
     dd if="$src" ibs=$offset skip=1 | tar -xf -
     cd Unix
+
+    runHook postUnpack
   '';
 
   installPhase = ''
+    runHook preInstall
+
     cd Installer
     # don't restrict PATH, that has already been done
     sed -i -e 's/^PATH=/# PATH=/' MathInstaller
 
     echo "=== Running MathInstaller ==="
     ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/Mathematica -platforms=${platform} -silent
+
+    runHook postInstall
   '';
 
   preFixup = ''
diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
index 4274b4b52bfa..8b9d510fe36a 100644
--- a/pkgs/build-support/fetchmavenartifact/default.nix
+++ b/pkgs/build-support/fetchmavenartifact/default.nix
@@ -63,12 +63,15 @@ let
 in
   stdenv.mkDerivation {
     name = name_;
-    phases = "installPhase fixupPhase";
     # By moving the jar to $out/share/java we make it discoverable by java
     # packages packages that mention this derivation in their buildInputs.
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/share/java
       ln -s ${jar} $out/share/java/${artifactId}-${version}.jar
+
+      runHook postInstall
     '';
     # We also add a `jar` attribute that can be used to easily obtain the path
     # to the downloaded jar file.
diff --git a/pkgs/data/misc/colemak-dh/default.nix b/pkgs/data/misc/colemak-dh/default.nix
index f36832ff42d8..a6dce9fe17d6 100644
--- a/pkgs/data/misc/colemak-dh/default.nix
+++ b/pkgs/data/misc/colemak-dh/default.nix
@@ -15,8 +15,6 @@ stdenvNoCC.mkDerivation rec {
     sparseCheckout = "console";
   };
 
-  phases = [ "unpackPhase" "installPhase" ];
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/development/tools/neoload/default.nix b/pkgs/development/tools/neoload/default.nix
index b7e927dbfd07..a0077e8c4f2b 100644
--- a/pkgs/development/tools/neoload/default.nix
+++ b/pkgs/development/tools/neoload/default.nix
@@ -43,7 +43,6 @@ in stdenv.mkDerivation rec {
         sha256 = "1z66jiwcxixsqqwa0f4q8m2p5kna4knq6lic8y8l74dgv25mw912"; } );
 
   nativeBuildInputs = [ makeWrapper ];
-  phases = [ "installPhase" ];
 
   # TODO: load generator / monitoring agent only builds
 
diff --git a/pkgs/games/vessel/default.nix b/pkgs/games/vessel/default.nix
index 7c535cb323ec..45bfd534cb22 100644
--- a/pkgs/games/vessel/default.nix
+++ b/pkgs/games/vessel/default.nix
@@ -18,7 +18,6 @@ stdenv.mkDerivation rec {
       sha256 = "1vpwcrjiln2mx43h7ib3jnccyr3chk7a5x2bw9kb4lw8ycygvg96";
     } else throw "unsupported platform ${stdenv.hostPlatform.system} only i686-linux supported for now.";
 
-  phases = "installPhase";
   ld_preload = ./isatty.c;
 
   libPath = lib.makeLibraryPath [ stdenv.cc.cc stdenv.cc.libc ]
diff --git a/pkgs/games/worldofgoo/default.nix b/pkgs/games/worldofgoo/default.nix
index 00a8af6d8b70..e832c658f6fd 100644
--- a/pkgs/games/worldofgoo/default.nix
+++ b/pkgs/games/worldofgoo/default.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ unzip ];
   sourceRoot = pname;
-  phases = [ "unpackPhase installPhase" ];
 
   libPath = lib.makeLibraryPath [ stdenv.cc.cc.lib stdenv.cc.libc SDL2 SDL2_mixer
     libogg libvorbis ];
