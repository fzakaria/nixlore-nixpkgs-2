From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-packages: cleanup using `statix` and `deadnix`
Date: Fri, 21 Oct 2022 19:37:39 +0000
Message-ID: <197108.patch.4a499a38ddf8@nixpkgs.nixlore.dev>
In-Reply-To: <197108@nixpkgs.nixlore.dev>
References: <197108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197108/commits/4a499a38ddf8cd9e1a4693ef7f027f070ae293b3
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 427 +++++++++++++++-----------------
 1 file changed, 203 insertions(+), 224 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af68606d049b..61d463b3bb0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -100,7 +100,7 @@ with pkgs;
   # marked with this.
   inherit (lib) dontRecurseIntoAttrs;
 
-  stringsWithDeps = lib.stringsWithDeps;
+  inherit (lib) stringsWithDeps;
 
   ### Evaluating the entire Nixpkgs naively will fail, make failure fast
   AAAAAASomeThingsFailToEvaluate = throw ''
@@ -139,14 +139,14 @@ with pkgs;
   # See also allTestsForSystem in nixos/release.nix
   nixosTests = import ../../nixos/tests/all-tests.nix {
     inherit pkgs;
-    system = stdenv.hostPlatform.system;
+    inherit (stdenv.hostPlatform) system;
     callTest = config: config.test;
   } // {
     # for typechecking of the scripts and evaluation of
     # the nodes, without running VMs.
     allDrivers = import ../../nixos/tests/all-tests.nix {
       inherit pkgs;
-      system = stdenv.hostPlatform.system;
+      inherit (stdenv.hostPlatform) system;
       callTest = config: config.test.driver;
     };
   };
@@ -590,7 +590,7 @@ with pkgs;
 
   didu = callPackage ../tools/misc/didu { };
 
-  diffPlugins = (callPackage ../build-support/plugins.nix {}).diffPlugins;
+  inherit (callPackage ../build-support/plugins.nix {}) diffPlugins;
 
   dieHook = makeSetupHook {} ../build-support/setup-hooks/die.sh;
 
@@ -606,7 +606,7 @@ with pkgs;
   grsync = callPackage ../applications/misc/grsync { };
 
   dockerTools = callPackage ../build-support/docker {
-    writePython3 = buildPackages.writers.writePython3;
+    inherit (buildPackages.writers) writePython3;
   };
 
   fakeNss = callPackage ../build-support/fake-nss { };
@@ -715,8 +715,7 @@ with pkgs;
 
   fetchgit = (callPackage ../build-support/fetchgit {
     git = buildPackages.gitMinimal;
-    cacert = buildPackages.cacert;
-    git-lfs = buildPackages.git-lfs;
+    inherit (buildPackages) cacert git-lfs;
   }) // { # fetchgit is a function, so we use // instead of passthru.
     tests = pkgs.tests.fetchgit;
   };
@@ -2319,7 +2318,7 @@ with pkgs;
     httpServer = true;
   };
 
-  antennas = nodePackages.antennas;
+  inherit (nodePackages) antennas;
 
   apg = callPackage ../tools/security/apg { };
 
@@ -2588,7 +2587,7 @@ with pkgs;
 
   flirc = libsForQt5.callPackage ../applications/video/flirc { };
 
-  flood = nodePackages.flood;
+  inherit (nodePackages) flood;
 
   font-config-info = callPackage ../tools/misc/font-config-info { };
 
@@ -3132,7 +3131,7 @@ with pkgs;
 
   tensor = libsForQt5.callPackage ../applications/networking/instant-messengers/tensor { };
 
-  libtensorflow = python3.pkgs.tensorflow.libtensorflow;
+  inherit (python3.pkgs.tensorflow) libtensorflow;
 
   libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix {
     cudaSupport = config.cudaSupport or false;
@@ -3243,7 +3242,7 @@ with pkgs;
 
   bundletool = callPackage ../development/tools/bundletool { };
 
-  bustle = haskellPackages.bustle;
+  inherit (haskellPackages) bustle;
 
   bwm_ng = callPackage ../tools/networking/bwm-ng { };
 
@@ -3331,7 +3330,7 @@ with pkgs;
   keystone = callPackage ../development/libraries/keystone { };
 
   casync = callPackage ../applications/networking/sync/casync {
-    sphinx = buildPackages.python3Packages.sphinx;
+    inherit (buildPackages.python3Packages) sphinx;
   };
 
   cataract          = callPackage ../applications/misc/cataract { };
@@ -3429,7 +3428,7 @@ with pkgs;
 
   cloudflared = callPackage ../applications/networking/cloudflared { };
 
-  cloudflare-dyndns = python3Packages.cloudflare-dyndns;
+  inherit (python3Packages) cloudflare-dyndns;
 
   cloudmonkey = callPackage ../tools/virtualization/cloudmonkey { };
 
@@ -3978,7 +3977,7 @@ with pkgs;
 
   fastJson = callPackage ../development/libraries/fastjson { };
 
-  fast-cli = nodePackages.fast-cli;
+  inherit (nodePackages) fast-cli;
 
   fast-cpp-csv-parser = callPackage ../development/libraries/fast-cpp-csv-parser { };
 
@@ -4710,7 +4709,7 @@ with pkgs;
   pcp = callPackage ../tools/misc/pcp { };
 
   persepolis = python3Packages.callPackage ../tools/networking/persepolis {
-    wrapQtAppsHook = qt5.wrapQtAppsHook;
+    inherit (qt5) wrapQtAppsHook;
   };
 
   pev = callPackage ../development/tools/analysis/pev { };
@@ -5232,7 +5231,7 @@ with pkgs;
   inherit (callPackages ../tools/filesystems/ceph {
     lua = lua5_4;
     # needs to be the same openssl version as python/pyopenssl
-    curl = (curl.override { openssl = openssl_1_1; });
+    curl = curl.override { openssl = openssl_1_1; };
   })
     ceph
     ceph-client;
@@ -5646,7 +5645,7 @@ with pkgs;
 
   crd2pulumi = callPackage ../development/tools/crd2pulumi { };
 
-  create-cycle-app = nodePackages.create-cycle-app;
+  inherit (nodePackages) create-cycle-app;
 
   createrepo_c = callPackage ../tools/package-management/createrepo_c { };
 
@@ -5678,7 +5677,7 @@ with pkgs;
   cudaPackages = recurseIntoAttrs cudaPackages_11;
 
   # TODO: move to alias
-  cudatoolkit = cudaPackages.cudatoolkit;
+  inherit (cudaPackages) cudatoolkit;
   cudatoolkit_11 = cudaPackages_11.cudatoolkit;
 
   curie = callPackage ../data/fonts/curie { };
@@ -6618,7 +6617,7 @@ with pkgs;
   findup = callPackage ../tools/misc/findup { };
 
   bsd-finger = callPackage ../tools/networking/bsd-finger { };
-  bsd-fingerd = bsd-finger.override({ buildClient = false; });
+  bsd-fingerd = bsd-finger.override { buildClient = false; };
 
   iprange = callPackage ../applications/networking/firehol/iprange.nix {};
 
@@ -7700,7 +7699,7 @@ with pkgs;
 
   harePackages = recurseIntoAttrs (callPackage ../development/compilers/hare { });
 
-  ham = pkgs.perlPackages.ham;
+  inherit (pkgs.perlPackages) ham;
 
   hardinfo = callPackage ../tools/system/hardinfo { };
 
@@ -7776,9 +7775,9 @@ with pkgs;
 
   hfsprogs = callPackage ../tools/filesystems/hfsprogs { };
 
-  highlight = callPackage ../tools/text/highlight ({
+  highlight = callPackage ../tools/text/highlight {
     lua = lua5;
-  });
+  };
 
   hockeypuck = callPackage ../servers/hockeypuck/server.nix { };
 
@@ -7792,7 +7791,7 @@ with pkgs;
 
   horst = callPackage ../tools/networking/horst { };
 
-  host = bind.host;
+  inherit (bind) host;
 
   hostess = callPackage ../development/tools/hostess {};
 
@@ -7918,7 +7917,7 @@ with pkgs;
 
   inherit (callPackages ../tools/filesystems/irods rec {
     stdenv = llvmPackages.libcxxStdenv;
-    libcxx = llvmPackages.libcxx;
+    inherit (llvmPackages) libcxx;
     boost = boost17x.override { inherit stdenv; };
     fmt = fmt_8.override { inherit stdenv; };
     nanodbc_llvm = nanodbc.override { inherit stdenv; };
@@ -8166,7 +8165,7 @@ with pkgs;
 
   john = callPackage ../tools/security/john { };
 
-  joplin = nodePackages.joplin;
+  inherit (nodePackages) joplin;
 
   joplin-desktop = callPackage ../applications/misc/joplin-desktop { };
 
@@ -8757,7 +8756,7 @@ with pkgs;
 
   nodePackages = dontRecurseIntoAttrs nodejs.pkgs;
 
-  node2nix = nodePackages.node2nix;
+  inherit (nodePackages) node2nix;
 
   openipmi = callPackage ../tools/system/openipmi { };
 
@@ -9141,7 +9140,7 @@ with pkgs;
   mangareader = libsForQt5.callPackage ../applications/graphics/mangareader { };
 
   mangohud = callPackage ../tools/graphics/mangohud {
-    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
+    inherit (linuxPackages.nvidia_x11.settings) libXNVCtrl;
     mangohud32 = pkgsi686Linux.mangohud;
     inherit (python3Packages) Mako;
   };
@@ -9741,7 +9740,7 @@ with pkgs;
   nssmdns = callPackage ../tools/networking/nss-mdns { };
 
   nvfancontrol = callPackage ../tools/misc/nvfancontrol {
-    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
+    inherit (linuxPackages.nvidia_x11.settings) libXNVCtrl;
   };
 
   nvimpager = callPackage ../tools/misc/nvimpager { };
@@ -10302,11 +10301,11 @@ with pkgs;
 
   pinentry = libsForQt5.callPackage ../tools/security/pinentry { };
 
-  pinentry-curses = (lib.getOutput "curses" pinentry);
-  pinentry-emacs = (lib.getOutput "emacs" pinentry);
-  pinentry-gtk2 = (lib.getOutput "gtk2" pinentry);
-  pinentry-qt = (lib.getOutput "qt" pinentry);
-  pinentry-gnome = (lib.getOutput "gnome3" pinentry);
+  pinentry-curses = lib.getOutput "curses" pinentry;
+  pinentry-emacs = lib.getOutput "emacs" pinentry;
+  pinentry-gtk2 = lib.getOutput "gtk2" pinentry;
+  pinentry-qt = lib.getOutput "qt" pinentry;
+  pinentry-gnome = lib.getOutput "gnome3" pinentry;
 
   pinentry_mac = callPackage ../tools/security/pinentry/mac.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
@@ -10403,7 +10402,7 @@ with pkgs;
 
   pls = callPackage ../tools/misc/pls { };
 
-  pm2 = nodePackages.pm2;
+  inherit (nodePackages) pm2;
 
   pmenu = callPackage ../tools/X11/pmenu { };
 
@@ -10571,7 +10570,7 @@ with pkgs;
   psutils = callPackage ../tools/typesetting/psutils { };
 
   psensor = callPackage ../tools/system/psensor {
-    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
+    inherit (linuxPackages.nvidia_x11.settings) libXNVCtrl;
   };
 
   pubs = callPackage ../tools/misc/pubs {};
@@ -10874,7 +10873,7 @@ with pkgs;
 
   recoll = libsForQt5.callPackage ../applications/search/recoll { };
 
-  redoc-cli = nodePackages.redoc-cli;
+  inherit (nodePackages) redoc-cli;
 
   reflex = callPackage ../development/tools/reflex { };
 
@@ -11033,7 +11032,7 @@ with pkgs;
 
   rubber = callPackage ../tools/typesetting/rubber { };
 
-  rubocop = rubyPackages.rubocop;
+  inherit (rubyPackages) rubocop;
 
   runningx = callPackage ../tools/X11/runningx { };
 
@@ -11284,7 +11283,7 @@ with pkgs;
 
   shotwell = callPackage ../applications/graphics/shotwell { };
 
-  shout = nodePackages.shout;
+  inherit (nodePackages) shout;
 
   showmethekey = callPackage ../applications/video/showmethekey { };
 
@@ -11499,7 +11498,7 @@ with pkgs;
 
   soundconverter = callPackage ../applications/audio/soundconverter { };
 
-  soundkonverter = libsForQt5.soundkonverter;
+  inherit (libsForQt5) soundkonverter;
 
   soundwireserver = callPackage ../applications/audio/soundwireserver { };
 
@@ -11607,7 +11606,7 @@ with pkgs;
 
   stgit = callPackage ../applications/version-management/git-and-tools/stgit { };
 
-  strip-nondeterminism = perlPackages.strip-nondeterminism;
+  inherit (perlPackages) strip-nondeterminism;
 
   structure-synth = callPackage ../tools/graphics/structure-synth { };
 
@@ -11699,7 +11698,7 @@ with pkgs;
 
   stylish-haskell = haskell.lib.compose.justStaticExecutables haskellPackages.stylish-haskell;
 
-  su = shadow.su;
+  inherit (shadow) su;
 
   subjs = callPackage ../tools/security/subjs { };
 
@@ -11919,7 +11918,7 @@ with pkgs;
 
   theLoungePlugins = with lib; let
     pkgs = filterAttrs (name: _: hasPrefix "thelounge-" name) nodePackages;
-    getPackagesWithPrefix = prefix: mapAttrs' (name: pkg: nameValuePair (removePrefix ("thelounge-" + prefix + "-") name) pkg)
+    getPackagesWithPrefix = prefix: mapAttrs' (name: nameValuePair (removePrefix ("thelounge-" + prefix + "-") name))
       (filterAttrs (name: _: hasPrefix ("thelounge-" + prefix + "-") name) pkgs);
   in
   recurseIntoAttrs {
@@ -12207,7 +12206,7 @@ with pkgs;
   oysttyer = callPackage ../applications/networking/instant-messengers/oysttyer { };
 
   twilight = callPackage ../tools/graphics/twilight {
-    libX11 = xorg.libX11;
+    inherit (xorg) libX11;
   };
 
   twitch-chat-downloader = python3Packages.callPackage ../applications/misc/twitch-chat-downloader { };
@@ -12789,7 +12788,7 @@ with pkgs;
     varnish60Packages varnish71Packages varnish72Packages;
 
   varnishPackages = varnish71Packages;
-  varnish = varnishPackages.varnish;
+  inherit (varnishPackages) varnish;
 
   hitch = callPackage ../servers/hitch { };
 
@@ -12895,7 +12894,7 @@ with pkgs;
     buildGoModule = buildGo117Module;
   };
 
-  wring = nodePackages.wring;
+  inherit (nodePackages) wring;
 
   wrk = callPackage ../tools/networking/wrk { };
 
@@ -13469,8 +13468,7 @@ with pkgs;
 
   chez-matchable = callPackage ../development/chez-modules/chez-matchable { };
 
-  libclang = llvmPackages.libclang;
-  clang-manpages = llvmPackages.clang-manpages;
+  inherit (llvmPackages) libclang clang-manpages;
 
   clang-sierraHack = clang.override {
     name = "clang-wrapper-with-reexport-hack";
@@ -13479,7 +13477,7 @@ with pkgs;
     };
   };
 
-  clang = llvmPackages.clang;
+  inherit (llvmPackages) clang;
   clang_5  = llvmPackages_5.clang;
   clang_6  = llvmPackages_6.clang;
   clang_7  = llvmPackages_7.clang;
@@ -13547,7 +13545,7 @@ with pkgs;
 
   clasp-common-lisp = callPackage ../development/compilers/clasp {
     llvmPackages = llvmPackages_6;
-    stdenv = llvmPackages_6.stdenv;
+    inherit (llvmPackages_6) stdenv;
   };
 
   clean = callPackage ../development/compilers/clean { };
@@ -13664,7 +13662,7 @@ with pkgs;
   gerbil = callPackage ../development/compilers/gerbil { };
   gerbil-unstable = callPackage ../development/compilers/gerbil/unstable.nix { };
   gerbil-support = callPackage ../development/compilers/gerbil/gerbil-support.nix { };
-  gerbilPackages-unstable = gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
+  inherit (gerbil-support) gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
 
   inherit (let
       num =
@@ -13722,7 +13720,7 @@ with pkgs;
     in lowPrio (wrapCCWith {
       cc = cc.cc.override {
         stdenv = overrideCC stdenv (wrapCCWith {
-          cc = cc.cc;
+          inherit (cc) cc;
           inherit bintools;
           libc = glibc_multi;
         });
@@ -14198,7 +14196,7 @@ with pkgs;
 
   stylish-cabal = haskell.lib.compose.justStaticExecutables haskellPackages.stylish-cabal;
 
-  lhs2tex = haskellPackages.lhs2tex;
+  inherit (haskellPackages) lhs2tex;
 
   all-cabal-hashes = callPackage ../data/misc/hackage { };
 
@@ -14206,15 +14204,15 @@ with pkgs;
 
   psc-package = callPackage ../development/compilers/purescript/psc-package { };
 
-  purescript-psa = nodePackages.purescript-psa;
+  inherit (nodePackages) purescript-psa;
 
   purenix = haskell.lib.compose.justStaticExecutables haskellPackages.purenix;
 
   spago = callPackage ../development/tools/purescript/spago { };
 
-  pulp = nodePackages.pulp;
+  inherit (nodePackages) pulp;
 
-  pscid = nodePackages.pscid;
+  inherit (nodePackages) pscid;
 
   coreboot-toolchain = recurseIntoAttrs (callPackage ../development/tools/misc/coreboot-toolchain { });
 
@@ -14227,12 +14225,11 @@ with pkgs;
 
   tacacsplus = callPackage ../servers/tacacsplus { };
 
-  tamarin-prover =
-    (haskellPackages.callPackage ../applications/science/logic/tamarin-prover {
-      # NOTE: do not use the haskell packages 'graphviz' and 'maude'
-      inherit maude which;
-      graphviz = graphviz-nox;
-    });
+  tamarin-prover = haskellPackages.callPackage ../applications/science/logic/tamarin-prover {
+    # NOTE: do not use the haskell packages 'graphviz' and 'maude'
+    inherit maude which;
+    graphviz = graphviz-nox;
+  };
 
   inherit (callPackage ../development/compilers/haxe {
     inherit (darwin.apple_sdk.frameworks) Security;
@@ -14275,7 +14272,7 @@ with pkgs;
   gprolog = callPackage ../development/compilers/gprolog { };
 
   gwe = callPackage ../tools/misc/gwe {
-    nvidia_x11 = linuxPackages.nvidia_x11;
+    inherit (linuxPackages) nvidia_x11;
   };
 
   gwt240 = callPackage ../development/compilers/gwt/2.4.0.nix { };
@@ -14317,30 +14314,26 @@ with pkgs;
   inherit (javaPackages) openjfx11 openjfx15 openjfx17;
   openjfx = openjfx17;
 
-  openjdk8-bootstrap = javaPackages.compiler.openjdk8-bootstrap;
-  openjdk8 = javaPackages.compiler.openjdk8;
+  inherit (javaPackages.compiler) openjdk8-bootstrap openjdk8;
   openjdk8_headless = javaPackages.compiler.openjdk8.headless;
   jdk8 = openjdk8;
   jdk8_headless = openjdk8_headless;
   jre8 = openjdk8.jre;
   jre8_headless = openjdk8_headless.jre;
 
-  openjdk11-bootstrap = javaPackages.compiler.openjdk11-bootstrap;
-  openjdk11 = javaPackages.compiler.openjdk11;
+  inherit (javaPackages.compiler) openjdk11-bootstrap openjdk11;
   openjdk11_headless = javaPackages.compiler.openjdk11.headless;
   jdk11 = openjdk11;
   jdk11_headless = openjdk11_headless;
 
-  openjdk17-bootstrap = javaPackages.compiler.openjdk17-bootstrap;
-  openjdk17 = javaPackages.compiler.openjdk17;
+  inherit (javaPackages.compiler) openjdk17-bootstrap openjdk17;
   openjdk17_headless = javaPackages.compiler.openjdk17.headless;
   jdk17 = openjdk17;
   jdk17_headless = openjdk17_headless;
 
-  openjdk16-bootstrap = javaPackages.compiler.openjdk16-bootstrap;
+  inherit (javaPackages.compiler) openjdk16-bootstrap;
 
-  openjdk18-bootstrap = javaPackages.compiler.openjdk18-bootstrap;
-  openjdk18 = javaPackages.compiler.openjdk18;
+  inherit (javaPackages.compiler) openjdk18-bootstrap openjdk18;
   openjdk18_headless = javaPackages.compiler.openjdk18.headless;
   jdk18 = openjdk18;
   jdk18_headless = openjdk18_headless;
@@ -14367,8 +14360,7 @@ with pkgs;
     recurseIntoAttrs (callPackage ../development/compilers/graalvm/community-edition {
       inherit (darwin.apple_sdk.frameworks) Foundation;
     });
-  graalvm11-ce = graalvmCEPackages.graalvm11-ce;
-  graalvm17-ce = graalvmCEPackages.graalvm17-ce;
+  inherit (graalvmCEPackages) graalvm11-ce graalvm17-ce;
   buildGraalvmNativeImage = callPackage ../build-support/build-graalvm-native-image {
     graalvm = graalvm11-ce;
   };
@@ -14482,11 +14474,11 @@ with pkgs;
   kotlin-language-server = callPackage ../development/tools/kotlin-language-server {};
 
   lazarus = callPackage ../development/compilers/fpc/lazarus.nix {
-    fpc = fpc;
+    inherit fpc;
   };
 
   lazarus-qt = libsForQt5.callPackage ../development/compilers/fpc/lazarus.nix {
-    fpc = fpc;
+    inherit fpc;
     withQt = true;
   };
 
@@ -14502,7 +14494,7 @@ with pkgs;
       Cocoa AudioToolbox OpenGL Foundation ForceFeedback;
   };
 
-  lld = llvmPackages.lld;
+  inherit (llvmPackages) lld;
   lld_5 = llvmPackages_5.lld;
   lld_6 = llvmPackages_6.lld;
   lld_7 = llvmPackages_7.lld;
@@ -14514,7 +14506,7 @@ with pkgs;
   lld_13 = llvmPackages_13.lld;
   lld_14 = llvmPackages_14.lld;
 
-  lldb = llvmPackages_latest.lldb;
+  inherit (llvmPackages_latest) lldb;
   lldb_5 = llvmPackages_5.lldb;
   lldb_6 = llvmPackages_6.lldb;
   lldb_7 = llvmPackages_7.lldb;
@@ -14526,7 +14518,7 @@ with pkgs;
   lldb_13 = llvmPackages_13.lldb;
   lldb_14 = llvmPackages_14.lldb;
 
-  llvm = llvmPackages.llvm;
+  inherit (llvmPackages) llvm;
   llvm_5  = llvmPackages_5.llvm;
   llvm_6  = llvmPackages_6.llvm;
   llvm_7  = llvmPackages_7.llvm;
@@ -14538,8 +14530,7 @@ with pkgs;
   llvm_13 = llvmPackages_13.llvm;
   llvm_14 = llvmPackages_14.llvm;
 
-  libllvm = llvmPackages.libllvm;
-  llvm-manpages = llvmPackages.llvm-manpages;
+  inherit (llvmPackages) libllvm llvm-manpages;
 
   llvmPackages = let
     latest_version = lib.toInt
@@ -14735,7 +14726,7 @@ with pkgs;
     { stdenv = gcc10StdenvCompat; ocamlPackages = ocaml-ng.ocamlPackages_4_05; };
 
   ocaml-ng = callPackage ./ocaml-packages.nix { };
-  ocaml = ocamlPackages.ocaml;
+  inherit (ocamlPackages) ocaml;
 
   ocamlPackages = recurseIntoAttrs ocaml-ng.ocamlPackages;
 
@@ -14787,7 +14778,7 @@ with pkgs;
 
   ponyc = callPackage ../development/compilers/ponyc {
     # Upstream pony has dropped support for versions compiled with gcc.
-    stdenv = llvmPackages_9.stdenv;
+    inherit (llvmPackages_9) stdenv;
   };
 
   pony-corral = callPackage ../development/compilers/ponyc/pony-corral.nix { };
@@ -15083,7 +15074,7 @@ with pkgs;
 
   rhack = callPackage ../development/tools/rust/rhack { };
   roogle = callPackage ../development/tools/rust/roogle { };
-  rustfmt = rustPackages.rustfmt;
+  inherit (rustPackages) rustfmt;
   rustracer = callPackage ../development/tools/rust/racer {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -15311,13 +15302,13 @@ with pkgs;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
 
-    noLibc = (self.libc == null);
+    noLibc = self.libc == null;
 
     inherit bintools libc;
     inherit (darwin) postLinkSignHook signingUtils;
   } // extraArgs; in self);
 
-  yaml-language-server = nodePackages.yaml-language-server;
+  inherit (nodePackages) yaml-language-server;
 
   # prolog
   yap = callPackage ../development/compilers/yap { };
@@ -15334,7 +15325,7 @@ with pkgs;
   zulip = callPackage ../applications/networking/instant-messengers/zulip {
     # Bubblewrap breaks zulip, see https://github.com/NixOS/nixpkgs/pull/97264#issuecomment-704454645
     appimageTools = pkgs.appimageTools.override {
-      buildFHSUserEnv = pkgs.buildFHSUserEnv;
+      inherit (pkgs) buildFHSUserEnv;
     };
   };
 
@@ -15571,8 +15562,7 @@ with pkgs;
 
   luajit = luajit_2_1;
 
-  luarocks = luaPackages.luarocks;
-  luarocks-nix = luaPackages.luarocks-nix;
+  inherit (luaPackages) luarocks luarocks-nix;
 
   luau = callPackage ../development/interpreters/luau { };
 
@@ -15613,7 +15603,7 @@ with pkgs;
 
   octave = callPackage ../development/interpreters/octave {
     python = python3;
-    mkDerivation = stdenv.mkDerivation;
+    inherit (stdenv) mkDerivation;
   };
   octaveFull = libsForQt5.callPackage ../development/interpreters/octave {
     python = python3;
@@ -15767,7 +15757,7 @@ with pkgs;
   pysideApiextractor = callPackage ../development/python-modules/pyside/apiextractor.nix { };
   pysideGeneratorrunner = callPackage ../development/python-modules/pyside/generatorrunner.nix { };
 
-  svg2tikz = python27Packages.svg2tikz;
+  inherit (python27Packages) svg2tikz;
 
   svg2pdf = callPackage ../tools/graphics/svg2pdf { };
 
@@ -15850,7 +15840,7 @@ with pkgs;
 
   bundler-audit = callPackage ../tools/security/bundler-audit { };
 
-  solargraph = rubyPackages.solargraph;
+  inherit (rubyPackages) solargraph;
 
   rbenv = callPackage ../development/ruby-modules/rbenv { };
 
@@ -15942,7 +15932,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
 
-  wasm = ocamlPackages.wasm;
+  inherit (ocamlPackages) wasm;
 
   wasm3 = callPackage ../development/interpreters/wasm3 { };
 
@@ -16487,7 +16477,7 @@ with pkgs;
     overrideCC stdenv (buildPackages.ccacheWrapper.override ({
       inherit (stdenv) cc;
     } // lib.optionalAttrs (builtins.hasAttr "extraConfig" extraArgs) {
-      extraConfig = extraArgs.extraConfig;
+      inherit (extraArgs) extraConfig;
     }))) {
       inherit stdenv;
     });
@@ -16640,8 +16630,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  libcxx = llvmPackages.libcxx;
-  libcxxabi = llvmPackages.libcxxabi;
+  inherit (llvmPackages) libcxx libcxxabi;
 
   librarian-puppet-go = callPackage ../development/tools/librarian-puppet-go { };
 
@@ -16724,7 +16713,7 @@ with pkgs;
     then null
     else callPackage ../development/tools/misc/distcc/masq.nix {
       gccRaw = gcc.cc;
-      binutils = binutils;
+      inherit binutils;
     };
 
   dive = callPackage ../development/tools/dive { };
@@ -17265,7 +17254,7 @@ with pkgs;
   haskell-ci = haskell.lib.compose.justStaticExecutables haskellPackages.haskell-ci;
 
   neoload = callPackage ../development/tools/neoload {
-    licenseAccepted = (config.neoload.accept_license or false);
+    licenseAccepted = config.neoload.accept_license or false;
     fontsConf = makeFontsConf {
       fontDirectories = [
         dejavu_fonts.minimal
@@ -17312,7 +17301,7 @@ with pkgs;
 
   nrfutil = callPackage ../development/tools/misc/nrfutil { };
 
-  obelisk = callPackage ../development/tools/ocaml/obelisk { menhir = ocamlPackages.menhir; };
+  obelisk = callPackage ../development/tools/ocaml/obelisk { inherit (ocamlPackages) menhir; };
 
   obuild = callPackage ../development/tools/ocaml/obuild { };
 
@@ -17623,7 +17612,7 @@ with pkgs;
 
   sloccount = callPackage ../development/tools/misc/sloccount { };
 
-  sloc = nodePackages.sloc;
+  inherit (nodePackages) sloc;
 
   smatch = callPackage ../development/tools/analysis/smatch { };
 
@@ -17875,7 +17864,7 @@ with pkgs;
   xcodebuild = callPackage ../development/tools/xcbuild/wrapper.nix {
     inherit (darwin.apple_sdk.frameworks) CoreServices CoreGraphics ImageIO;
   };
-  xcodebuild6 = xcodebuild.override { stdenv = llvmPackages_6.stdenv; };
+  xcodebuild6 = xcodebuild.override { inherit (llvmPackages_6) stdenv; };
   xcbuild = xcodebuild;
   xcbuildHook = makeSetupHook {
     deps = [ xcbuild ];
@@ -18711,7 +18700,7 @@ with pkgs;
     jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   };
 
-  frog = res.languageMachines.frog;
+  inherit (res.languageMachines) frog;
 
   fstrcmp = callPackage ../development/libraries/fstrcmp { };
 
@@ -19407,36 +19396,36 @@ with pkgs;
 
   hyperscan = callPackage ../development/libraries/hyperscan { };
 
-  icu58 = callPackage (import ../development/libraries/icu/58.nix fetchurl) ({
+  icu58 = callPackage (import ../development/libraries/icu/58.nix fetchurl) {
     nativeBuildRoot = buildPackages.icu58.override { buildRootOnly = true; };
-  });
-  icu60 = callPackage ../development/libraries/icu/60.nix ({
+  };
+  icu60 = callPackage ../development/libraries/icu/60.nix {
     nativeBuildRoot = buildPackages.icu60.override { buildRootOnly = true; };
-  });
-  icu63 = callPackage ../development/libraries/icu/63.nix ({
+  };
+  icu63 = callPackage ../development/libraries/icu/63.nix {
     nativeBuildRoot = buildPackages.icu63.override { buildRootOnly = true; };
-  });
-  icu64 = callPackage ../development/libraries/icu/64.nix ({
+  };
+  icu64 = callPackage ../development/libraries/icu/64.nix {
     nativeBuildRoot = buildPackages.icu64.override { buildRootOnly = true; };
-  });
-  icu66 = callPackage ../development/libraries/icu/66.nix ({
+  };
+  icu66 = callPackage ../development/libraries/icu/66.nix {
     nativeBuildRoot = buildPackages.icu66.override { buildRootOnly = true; };
-  });
-  icu67 = callPackage ../development/libraries/icu/67.nix ({
+  };
+  icu67 = callPackage ../development/libraries/icu/67.nix {
     nativeBuildRoot = buildPackages.icu67.override { buildRootOnly = true; };
-  });
-  icu68 = callPackage ../development/libraries/icu/68.nix ({
+  };
+  icu68 = callPackage ../development/libraries/icu/68.nix {
     nativeBuildRoot = buildPackages.icu68.override { buildRootOnly = true; };
-  });
-  icu69 = callPackage ../development/libraries/icu/69.nix ({
+  };
+  icu69 = callPackage ../development/libraries/icu/69.nix {
     nativeBuildRoot = buildPackages.icu69.override { buildRootOnly = true; };
-  });
-  icu70 = callPackage ../development/libraries/icu/70.nix ({
+  };
+  icu70 = callPackage ../development/libraries/icu/70.nix {
     nativeBuildRoot = buildPackages.icu70.override { buildRootOnly = true; };
-  });
-  icu71 = callPackage ../development/libraries/icu/71.nix ({
+  };
+  icu71 = callPackage ../development/libraries/icu/71.nix {
     nativeBuildRoot = buildPackages.icu71.override { buildRootOnly = true; };
-  });
+  };
 
   icu = icu71;
 
@@ -19476,7 +19465,7 @@ with pkgs;
     x11Support = false;
   };
 
-  imlibsetroot = callPackage ../applications/graphics/imlibsetroot { libXinerama = xorg.libXinerama; } ;
+  imlibsetroot = callPackage ../applications/graphics/imlibsetroot { inherit (xorg) libXinerama; } ;
 
   impy = callPackage ../development/libraries/impy { };
 
@@ -20959,7 +20948,7 @@ with pkgs;
   };
 
   libxml2Python = let
-    libxml2 = python2Packages.libxml2;
+    inherit (python2Packages) libxml2;
   in pkgs.buildEnv { # slightly hacky
     name = "libxml2+py-${res.libxml2.version}";
     paths = with libxml2; [ dev bin py ];
@@ -21626,7 +21615,7 @@ with pkgs;
 
   pipelight = callPackage ../tools/misc/pipelight {
     stdenv = stdenv_32bit;
-    wine-staging = pkgsi686Linux.wine-staging;
+    inherit (pkgsi686Linux) wine-staging;
   };
 
   pkcs11helper = callPackage ../development/libraries/pkcs11helper { };
@@ -21788,7 +21777,7 @@ with pkgs;
       inherit darwin;
       inherit buildPackages;
       stdenv = if stdenv.cc.isGNU
-        then (if (stdenv.targetPlatform.isx86_64) then gcc10Stdenv else gcc9Stdenv)
+        then (if stdenv.targetPlatform.isx86_64 then gcc10Stdenv else gcc9Stdenv)
         else stdenv;
     });
 
@@ -21801,7 +21790,7 @@ with pkgs;
       inherit darwin;
       inherit buildPackages;
       stdenv = if stdenv.cc.isGNU
-        then (if (stdenv.targetPlatform.isx86_64) then gcc10Stdenv else gcc9Stdenv)
+        then (if stdenv.targetPlatform.isx86_64 then gcc10Stdenv else gcc9Stdenv)
         else stdenv;
     });
 
@@ -23006,7 +22995,7 @@ with pkgs;
   agdaPackages = callPackage ./agda-packages.nix {
     inherit (haskellPackages) Agda;
   };
-  agda = agdaPackages.agda;
+  inherit (agdaPackages) agda;
 
   ### DEVELOPMENT / LIBRARIES / BASH
 
@@ -23184,7 +23173,7 @@ with pkgs;
   perl = perl536;
   perlPackages = perl536Packages;
 
-  ack = perlPackages.ack;
+  inherit (perlPackages) ack;
 
   perlcritic = perlPackages.PerlCritic;
 
@@ -23347,7 +23336,7 @@ with pkgs;
   bftpd = callPackage ../servers/ftp/bftpd {};
 
   bind = callPackage ../servers/dns/bind { };
-  dnsutils = bind.dnsutils;
+  inherit (bind) dnsutils;
   dig = bind.dnsutils;
 
   bird = callPackage ../servers/bird { };
@@ -23372,7 +23361,7 @@ with pkgs;
     # upstream requires llvm12 as of v22.3.2.2
     inherit (llvmPackages_13) clang-unwrapped lld llvm;
     llvm-bintools = llvmPackages_13.bintools;
-    stdenv = llvmPackages_13.stdenv;
+    inherit (llvmPackages_13) stdenv;
   };
 
   clickhouse-cli = with python3Packages; toPythonApplication clickhouse-cli;
@@ -23705,18 +23694,19 @@ with pkgs;
   mkchromecast = libsForQt5.callPackage ../applications/networking/mkchromecast { };
 
   # Backwards compatibility.
-  mod_dnssd = apacheHttpdPackages.mod_dnssd;
-  mod_fastcgi = apacheHttpdPackages.mod_fastcgi;
-  mod_python = apacheHttpdPackages.mod_python;
-  mod_wsgi = apacheHttpdPackages.mod_wsgi;
-  mod_ca = apacheHttpdPackages.mod_ca;
-  mod_crl = apacheHttpdPackages.mod_crl;
-  mod_csr = apacheHttpdPackages.mod_csr;
-  mod_ocsp = apacheHttpdPackages.mod_ocsp;
-  mod_scep = apacheHttpdPackages.mod_scep;
-  mod_spkac = apacheHttpdPackages.mod_spkac;
-  mod_pkcs12 = apacheHttpdPackages.mod_pkcs12;
-  mod_timestamp = apacheHttpdPackages.mod_timestamp;
+  inherit (apacheHttpdPackages)
+    mod_dnssd
+    mod_fastcgi
+    mod_python
+    mod_wsgi
+    mod_ca
+    mod_crl
+    mod_csr
+    mod_ocsp
+    mod_scep
+    mod_spkac
+    mod_pkcs12
+    mod_timestamp;
 
   inherit (callPackages ../servers/mpd {
     inherit (darwin.apple_sdk.frameworks) AudioToolbox AudioUnit;
@@ -25072,7 +25062,7 @@ with pkgs;
       allowImportFromDerivation = false;
       configfile = linuxConfig {
         makeTarget = "tinyconfig";
-        src = base.src;
+        inherit (base) src;
       };
     };
     in tinyLinuxPackages.kernel;
@@ -25086,10 +25076,10 @@ with pkgs;
 
   # Testing (rc) kernel
   linuxPackages_testing = linuxKernel.packages.linux_testing;
-  linux_testing = linuxKernel.kernels.linux_testing;
+  inherit (linuxKernel.kernels) linux_testing;
 
   linuxPackages_testing_bcachefs = linuxKernel.packages.linux_testing_bcachefs;
-  linux_testing_bcachefs = linuxKernel.kernels.linux_testing_bcachefs;
+  inherit (linuxKernel.kernels) linux_testing_bcachefs;
 
   # Realtime kernel
   linuxPackages-rt = linuxKernel.packageAliases.linux_rt_default;
@@ -25105,11 +25095,11 @@ with pkgs;
   linuxPackages_4_19_hardened = linuxKernel.packages.linux_4_19_hardened;
   linux_4_19_hardened = linuxPackages_4_19_hardened.kernel;
   linuxPackages_5_4_hardened = linuxKernel.packages.linux_5_4_hardened;
-  linux_5_4_hardened = linuxKernel.kernels.linux_5_4_hardened;
+  inherit (linuxKernel.kernels) linux_5_4_hardened;
   linuxPackages_5_10_hardened = linuxKernel.packages.linux_5_10_hardened;
-  linux_5_10_hardened = linuxKernel.kernels.linux_5_10_hardened;
+  inherit (linuxKernel.kernels) linux_5_10_hardened;
   linuxPackages_5_15_hardened = linuxKernel.packages.linux_5_15_hardened;
-  linux_5_15_hardened = linuxKernel.kernels.linux_5_15_hardened;
+  inherit (linuxKernel.kernels) linux_5_15_hardened;
 
   # Hardkernel (Odroid) kernels.
   linuxPackages_hardkernel_latest = linuxKernel.packageAliases.linux_hardkernel_latest;
@@ -25127,17 +25117,17 @@ with pkgs;
 
   # XanMod kernel
   linuxPackages_xanmod = linuxKernel.packages.linux_xanmod;
-  linux_xanmod = linuxKernel.kernels.linux_xanmod;
+  inherit (linuxKernel.kernels) linux_xanmod;
   linuxPackages_xanmod_stable = linuxKernel.packages.linux_xanmod_stable;
-  linux_xanmod_stable = linuxKernel.kernels.linux_xanmod_stable;
+  inherit (linuxKernel.kernels) linux_xanmod_stable;
   linuxPackages_xanmod_latest = linuxKernel.packages.linux_xanmod_latest;
-  linux_xanmod_latest = linuxKernel.kernels.linux_xanmod_latest;
+  inherit (linuxKernel.kernels) linux_xanmod_latest;
   linuxPackages_xanmod_tt = linuxKernel.packages.linux_xanmod_tt;
-  linux_xanmod_tt = linuxKernel.kernels.linux_xanmod_tt;
+  inherit (linuxKernel.kernels) linux_xanmod_tt;
 
   linux-doc = callPackage ../os-specific/linux/kernel/htmldocs.nix { };
 
-  cryptodev = linuxKernel.packages.linux_4_9.cryptodev;
+  inherit (linuxKernel.packages.linux_4_9) cryptodev;
 
   dpdk = callPackage ../os-specific/linux/dpdk {
     kernel = null; # dpdk modules are in linuxPackages.dpdk.kmod
@@ -26047,7 +26037,7 @@ with pkgs;
 
   # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
   dejavu_fontsEnv = buildEnv {
-    name = dejavu_fonts.name;
+    inherit (dejavu_fonts) name;
     paths = [ dejavu_fonts.out ];
   };
 
@@ -27404,7 +27394,7 @@ with pkgs;
   };
 
   bluej = callPackage ../applications/editors/bluej {
-    jdk = jetbrains.jdk;
+    inherit (jetbrains) jdk;
   };
 
   bluejeans-gui = callPackage ../applications/networking/instant-messengers/bluejeans { };
@@ -27968,7 +27958,7 @@ with pkgs;
 
   emacs28 = callPackage ../applications/editors/emacs/28.nix {
     # use override to enable additional features
-    libXaw = xorg.libXaw;
+    inherit (xorg) libXaw;
     gconf = null;
     alsa-lib = null;
     acl = null;
@@ -28094,7 +28084,7 @@ with pkgs;
   gpg-mdp = callPackage ../applications/misc/gpg-mdp { };
 
   greenfoot = callPackage ../applications/editors/greenfoot {
-    jdk = jetbrains.jdk;
+    inherit (jetbrains) jdk;
   };
 
   gspeech = callPackage ../applications/audio/gspeech { };
@@ -28116,7 +28106,7 @@ with pkgs;
   keeweb = callPackage ../applications/misc/keeweb { };
 
   inherit (gnome) evince;
-  evolution-data-server = gnome.evolution-data-server;
+  inherit (gnome) evolution-data-server;
   evolution-data-server-gtk4 = evolution-data-server.override { withGtk3 = false; withGtk4 = true; };
   evolution-ews = callPackage ../applications/networking/mailreaders/evolution/evolution-ews { };
   evolution = callPackage ../applications/networking/mailreaders/evolution/evolution { };
@@ -28605,8 +28595,8 @@ with pkgs;
   fragments = callPackage ../applications/networking/p2p/fragments { };
 
   freecad = libsForQt5.callPackage ../applications/graphics/freecad {
-    boost = python3Packages.boost;
     inherit (python3Packages)
+      boost
       GitPython
       matplotlib
       pivy
@@ -28765,12 +28755,12 @@ with pkgs;
     inherit (qt5) wrapQtAppsHook;
   };
 
-  jetbrains = (recurseIntoAttrs (callPackages ../applications/editors/jetbrains {
+  jetbrains = recurseIntoAttrs (callPackages ../applications/editors/jetbrains {
     vmopts = config.jetbrains.vmopts or null;
-    jdk = jetbrains.jdk;
+    inherit (jetbrains) jdk;
   }) // {
     jdk = callPackage ../development/compilers/jetbrains-jdk {  };
-  });
+  };
 
   jmusicbot = callPackage ../applications/audio/jmusicbot { };
 
@@ -29427,7 +29417,7 @@ with pkgs;
   img2pdf = with python3Packages; toPythonApplication img2pdf;
 
   imgbrd-grabber = qt5.callPackage ../applications/graphics/imgbrd-grabber {
-    typescript = nodePackages.typescript;
+    inherit (nodePackages) typescript;
   };
 
   imgcat = callPackage ../applications/graphics/imgcat { };
@@ -29613,9 +29603,7 @@ with pkgs;
   klayout = libsForQt5.callPackage ../applications/misc/klayout { };
 
   klee = callPackage ../applications/science/logic/klee (with llvmPackages_11; {
-    clang = clang;
-    llvm = llvm;
-    stdenv = stdenv;
+    inherit clang llvm stdenv;
   });
 
   kmetronome = libsForQt5.callPackage ../applications/audio/kmetronome { };
@@ -30060,7 +30048,7 @@ with pkgs;
 
   magnetico = callPackage ../applications/networking/p2p/magnetico { };
 
-  mastodon-bot = nodePackages.mastodon-bot;
+  inherit (nodePackages) mastodon-bot;
 
   matchbox = callPackage ../applications/window-managers/matchbox { };
 
@@ -30250,7 +30238,7 @@ with pkgs;
   };
 
   monitor = callPackage ../applications/system/monitor {
-    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
+    inherit (linuxPackages.nvidia_x11.settings) libXNVCtrl;
   };
 
   moolticute = libsForQt5.callPackage ../applications/misc/moolticute { };
@@ -30420,20 +30408,20 @@ with pkgs;
 
   multimon-ng = callPackage ../applications/radio/multimon-ng { };
 
-  murmur = (callPackages ../applications/networking/mumble {
+  inherit (callPackages ../applications/networking/mumble {
       avahi = avahi-compat;
       pulseSupport = config.pulseaudio or false;
       iceSupport = config.murmur.iceSupport or true;
       grpcSupport = config.murmur.grpcSupport or true;
       qt5 = qt5_openssl_1_1;
-    }).murmur;
+    }) murmur;
 
-  mumble = (callPackages ../applications/networking/mumble {
+  inherit (callPackages ../applications/networking/mumble {
       avahi = avahi-compat;
       jackSupport = config.mumble.jackSupport or false;
       speechdSupport = config.mumble.speechdSupport or false;
       qt5 = qt5_openssl_1_1;
-    }).mumble;
+    }) mumble;
 
   mumble_overlay = callPackage ../applications/networking/mumble/overlay.nix {
     mumble_i686 = if stdenv.hostPlatform.system == "x86_64-linux"
@@ -30554,7 +30542,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
 
-  pcmanfm-qt = lxqt.pcmanfm-qt;
+  inherit (lxqt) pcmanfm-qt;
 
   pcmanx-gtk2 = callPackage ../applications/misc/pcmanx-gtk2 { };
 
@@ -30610,7 +30598,7 @@ with pkgs;
 
   ptex = callPackage ../development/libraries/ptex {};
 
-  pyright = nodePackages.pyright;
+  inherit (nodePackages) pyright;
 
   qbec = callPackage ../applications/networking/cluster/qbec { };
 
@@ -31165,7 +31153,7 @@ with pkgs;
 
   polar-bookshelf = callPackage ../applications/misc/polar-bookshelf { };
 
-  poezio = python3Packages.poezio;
+  inherit (python3Packages) poezio;
 
   pommed_light = callPackage ../os-specific/linux/pommed-light {};
 
@@ -31237,7 +31225,7 @@ with pkgs;
     # use the same stdenv as libsForQt514 to fix build
     boost = boost.override {
       stdenv = if stdenv.cc.isGNU
-        then (if (stdenv.targetPlatform.isx86_64) then gcc10Stdenv else gcc9Stdenv)
+        then (if stdenv.targetPlatform.isx86_64 then gcc10Stdenv else gcc9Stdenv)
         else stdenv;
       };
   };
@@ -31398,11 +31386,13 @@ with pkgs;
   };
 
   quodlibet-full = quodlibet.override {
-    inherit gtksourceview webkitgtk;
-    kakasi = kakasi;
-    keybinder3 = keybinder3;
-    libappindicator-gtk3 = libappindicator-gtk3;
-    libmodplug = libmodplug;
+    inherit
+      gtksourceview
+      webkitgtk
+      kakasi
+      keybinder3
+      libappindicator-gtk3
+      libmodplug;
     tag = "-full";
     withDbusPython = true;
     withMusicBrainzNgs = true;
@@ -31641,7 +31631,7 @@ with pkgs;
 
   sic-image-cli = callPackage ../tools/graphics/sic-image-cli { };
 
-  simple-scan = gnome.simple-scan;
+  inherit (gnome) simple-scan;
 
   sioyek = callPackage ../applications/misc/sioyek {
     inherit (libsForQt5) qmake qt3d qtbase wrapQtAppsHook;
@@ -31912,15 +31902,13 @@ with pkgs;
 
   stumpish = callPackage ../applications/window-managers/stumpish {};
 
-  stumpwm = lispPackages.stumpwm;
+  inherit (lispPackages) stumpwm;
 
   sublime = callPackage ../applications/editors/sublime/2 { };
 
   sublime3Packages = recurseIntoAttrs (callPackage ../applications/editors/sublime/3/packages.nix { });
 
-  sublime3 = sublime3Packages.sublime3;
-
-  sublime3-dev = sublime3Packages.sublime3-dev;
+  inherit (sublime3Packages) sublime3 sublime3-dev;
 
   inherit (recurseIntoAttrs (callPackage ../applications/editors/sublime/4/packages.nix { }))
     sublime4
@@ -32488,7 +32476,7 @@ with pkgs;
   wrapNeovimUnstable = callPackage ../applications/editors/neovim/wrapper.nix { };
   wrapNeovim = neovim-unwrapped: lib.makeOverridable (neovimUtils.legacyWrapper neovim-unwrapped);
   neovim-unwrapped = callPackage ../applications/editors/neovim {
-    CoreServices =  darwin.apple_sdk.frameworks.CoreServices;
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
     lua = luajit;
   };
 
@@ -32527,7 +32515,7 @@ with pkgs;
   };
 
   virt-manager-qt = libsForQt5.callPackage ../applications/virtualization/virt-manager/qt.nix {
-    qtermwidget = lxqt.qtermwidget;
+    inherit (lxqt) qtermwidget;
   };
 
   virtscreen = callPackage ../tools/admin/virtscreen {};
@@ -32579,7 +32567,7 @@ with pkgs;
   };
 
   bumblebee = callPackage ../tools/X11/bumblebee {
-    nvidia_x11 = linuxPackages.nvidia_x11;
+    inherit (linuxPackages) nvidia_x11;
     nvidia_x11_i686 = if stdenv.hostPlatform.system == "x86_64-linux"
       then pkgsi686Linux.linuxPackages.nvidia_x11.override { libsOnly = true; }
       else null;
@@ -32748,8 +32736,7 @@ with pkgs;
   wrapWeechat = callPackage ../applications/networking/irc/weechat/wrapper.nix { };
 
   weechat-unwrapped = callPackage ../applications/networking/irc/weechat {
-    inherit (darwin) libobjc;
-    inherit (darwin) libresolv;
+    inherit (darwin) libobjc libresolv;
     guile = guile_2_0;
   };
 
@@ -32898,7 +32885,7 @@ with pkgs;
 
   xxh = with python3Packages; toPythonApplication xxh;
 
-  kodiPackages = recurseIntoAttrs (kodi.packages);
+  kodiPackages = recurseIntoAttrs kodi.packages;
 
   kodi = callPackage ../applications/video/kodi {
     jre_headless = jdk11_headless;
@@ -32963,18 +32950,14 @@ with pkgs;
   xdotool = callPackage ../tools/X11/xdotool { };
 
   xed-editor = callPackage ../applications/editors/xed-editor {
-    xapp = cinnamon.xapp;
+    inherit (cinnamon) xapp;
   };
 
   xenPackages = recurseIntoAttrs (callPackage ../applications/virtualization/xen/packages.nix {});
 
   xen = xenPackages.xen-vanilla;
-  xen-slim = xenPackages.xen-slim;
-  xen-light = xenPackages.xen-light;
-
   xen_4_10 = xenPackages.xen_4_10-vanilla;
-  xen_4_10-slim = xenPackages.xen_4_10-slim;
-  xen_4_10-light = xenPackages.xen_4_10-light;
+  inherit (xenPackages) xen-slim xen-light xen_4_10-slim xen_4_10-light;
 
   xkbset = callPackage ../tools/X11/xkbset { };
 
@@ -33032,7 +33015,7 @@ with pkgs;
 
   xlife = callPackage ../applications/graphics/xlife { };
 
-  xmobar = haskellPackages.xmobar;
+  inherit (haskellPackages) xmobar;
 
   xmonad-log = callPackage ../tools/misc/xmonad-log { };
 
@@ -33177,7 +33160,7 @@ with pkgs;
 
   yutto = with python3.pkgs; toPythonApplication yutto;
 
-  yuview = libsForQt5.yuview;
+  inherit (libsForQt5) yuview;
 
   zam-plugins = callPackage ../applications/audio/zam-plugins { };
 
@@ -33266,7 +33249,7 @@ with pkgs;
     withGui = false;
   };
 
-  balanceofsatoshis = nodePackages.balanceofsatoshis;
+  inherit (nodePackages) balanceofsatoshis;
 
   bitcoin  = libsForQt5.callPackage ../applications/blockchains/bitcoin {
     boost = boost17x;
@@ -33307,7 +33290,7 @@ with pkgs;
   };
   bitcoind-abc = callPackage ../applications/blockchains/bitcoin-abc {
     boost = boost165;
-    mkDerivation = stdenv.mkDerivation;
+    inherit (stdenv) mkDerivation;
     withGui = false;
   };
 
@@ -33888,9 +33871,7 @@ with pkgs;
 
   dwarf-fortress-packages = recurseIntoAttrs (callPackage ../games/dwarf-fortress { });
 
-  dwarf-fortress = dwarf-fortress-packages.dwarf-fortress;
-
-  dwarf-therapist = dwarf-fortress-packages.dwarf-therapist;
+  inherit (dwarf-fortress-packages) dwarf-fortress dwarf-therapist;
 
   dxx-rebirth = callPackage ../games/dxx-rebirth { };
 
@@ -34041,7 +34022,7 @@ with pkgs;
   gltron = callPackage ../games/gltron { };
 
   gl-gsync-demo = callPackage ../games/gl-gsync-demo {
-    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
+    inherit (linuxPackages.nvidia_x11.settings) libXNVCtrl;
   };
 
   gmad = callPackage ../games/gmad { };
@@ -34561,7 +34542,7 @@ with pkgs;
 
   steam-tui = callPackage ../games/steam-tui { };
 
-  steamcmd = steamPackages.steamcmd;
+  inherit (steamPackages) steamcmd;
 
   steam-acf = callPackage ../tools/games/steam-acf { };
 
@@ -34818,7 +34799,7 @@ with pkgs;
     wxGTK = wxGTK32;
   });
 
-  zeroad = zeroadPackages.zeroad;
+  inherit (zeroadPackages) zeroad;
 
   _0verkill = callPackage ../games/0verkill { };
 
@@ -34924,7 +34905,7 @@ with pkgs;
 
   latte-dock = libsForQt5.callPackage ../applications/misc/latte-dock { };
 
-  gnome-themes-extra = gnome.gnome-themes-extra;
+  inherit (gnome) gnome-themes-extra;
 
   xrandr-invert-colors = callPackage ../applications/misc/xrandr-invert-colors { };
 
@@ -35457,7 +35438,7 @@ with pkgs;
   dl-poly-classic-mpi = callPackage ../applications/science/molecular-dynamics/dl-poly-classic { stdenv = gcc10StdenvCompat; };
 
   lammps = callPackage ../applications/science/molecular-dynamics/lammps {
-    fftw = fftw;
+    inherit fftw;
   };
 
   lammps-mpi = lowPrio (lammps.override { withMPI = true; });
@@ -35475,13 +35456,13 @@ with pkgs;
 
   gromacsDouble = lowPrio (gromacs.override {
     singlePrec = false;
-    fftw = fftw;
+    inherit fftw;
   });
 
   gromacsDoubleMpi = lowPrio (gromacs.override {
     singlePrec = false;
     enableMpi = true;
-    fftw = fftw;
+    inherit fftw;
   });
 
   gromacsCudaMpi = lowPrio (gromacs.override {
@@ -35725,7 +35706,7 @@ with pkgs;
   proverif = callPackage ../applications/science/logic/proverif { };
 
   satallax = callPackage ../applications/science/logic/satallax {
-    ocaml = ocaml-ng.ocamlPackages_4_01_0.ocaml;
+    inherit (ocaml-ng.ocamlPackages_4_01_0) ocaml;
   };
 
   saw-tools = callPackage ../applications/science/logic/saw-tools {};
@@ -35864,7 +35845,7 @@ with pkgs;
   nvc = callPackage ../applications/science/electronics/nvc { };
 
   openems = callPackage ../applications/science/electronics/openems {
-    qcsxcad = libsForQt5.qcsxcad;
+    inherit (libsForQt5) qcsxcad;
   };
 
   openroad = libsForQt5.callPackage ../applications/science/electronics/openroad { };
@@ -36657,7 +36638,7 @@ with pkgs;
   /*
     A NixOS/home-manager/arion/... module that sets the `pkgs` module argument.
    */
-  pkgsModule = { lib, options, ... }: {
+  pkgsModule = { options, ... }: {
     config =
       if options?nixpkgs.pkgs then {
         # legacy / nixpkgs.nix style
@@ -36701,7 +36682,7 @@ with pkgs;
   };
   nix-index = callPackage ../tools/package-management/nix-index/wrapper.nix { };
 
-  nix-linter = haskell.lib.compose.justStaticExecutables (haskellPackages.nix-linter);
+  nix-linter = haskell.lib.compose.justStaticExecutables haskellPackages.nix-linter;
 
   nixos-option = callPackage ../tools/nix/nixos-option { nix = nixVersions.nix_2_3; };
 
@@ -36732,7 +36713,7 @@ with pkgs;
 
   nix-top = callPackage ../tools/package-management/nix-top { };
 
-  nix-tree = haskell.lib.compose.justStaticExecutables (haskellPackages.nix-tree);
+  nix-tree = haskell.lib.compose.justStaticExecutables haskellPackages.nix-tree;
 
   nix-universal-prefetch = callPackage ../tools/package-management/nix-universal-prefetch { };
 
@@ -36807,7 +36788,7 @@ with pkgs;
         lib = { dev = mysql; }
       ;}
     ;};
-    mysql = mysql;
+    inherit mysql;
     pcre = pcre-cpp;
     jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   });
@@ -37050,7 +37031,7 @@ with pkgs;
   };
 
   sourceAndTags = callPackage ../misc/source-and-tags {
-    hasktags = haskellPackages.hasktags;
+    inherit (haskellPackages) hasktags;
   };
 
   spacenavd = callPackage ../misc/drivers/spacenavd {
@@ -37331,11 +37312,11 @@ with pkgs;
 
   wordpress = callPackage ../servers/web-apps/wordpress { };
 
-  wordpressPackages = ( callPackage ../servers/web-apps/wordpress/packages {
+  wordpressPackages = callPackage ../servers/web-apps/wordpress/packages {
     plugins = lib.importJSON ../servers/web-apps/wordpress/packages/plugins.json;
     themes = lib.importJSON ../servers/web-apps/wordpress/packages/themes.json;
     languages = lib.importJSON ../servers/web-apps/wordpress/packages/languages.json;
-  });
+  };
 
   wprecon = callPackage ../tools/security/wprecon { };
 
@@ -37682,9 +37663,7 @@ with pkgs;
 
   bcompare = libsForQt5.callPackage ../applications/version-management/bcompare {};
 
-  xp-pen-deco-01-v2-driver = libsForQt5.xp-pen-deco-01-v2-driver;
-
-  xp-pen-g430-driver = libsForQt5.xp-pen-g430-driver;
+  inherit (libsForQt5) xp-pen-deco-01-v2-driver xp-pen-g430-driver;
 
   new-session-manager = callPackage ../applications/audio/new-session-manager { };
 
