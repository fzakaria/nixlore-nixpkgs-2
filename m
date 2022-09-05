From: "Andrei Boar" <andrey.boar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] bob: init at 0.5.3
Date: Mon, 05 Sep 2022 09:55:00 +0000
Message-ID: <189832.patch.d3a5dd43b6eb@nixpkgs.nixlore.dev>
In-Reply-To: <189832@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832/commits/d3a5dd43b6ebd524b683385d4e0d03948108319b
X-GitHub-Login: zuzuleinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bob/default.nix      | 28 +++++++
 pkgs/top-level/all-packages.nix               | 78 ++-----------------
 2 files changed, 34 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/bob/default.nix

diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
new file mode 100644
index 000000000000..9b957b97c046
--- /dev/null
+++ b/pkgs/development/tools/build-managers/bob/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "bob";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "benchkram";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-JG1fysCqqd/MwpNhKJwLr4cTGq4/88f9OMMapb+r3bc=";
+  };
+
+  vendorSha256 = "sha256-R+zXGR5isoo76oc4lsFf9uCM0Kyi8dQiKEg4BUxtv+k=";
+
+  excludedPackages = ["example/server-db" "test/e2e"];
+  
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A build system for microservices";
+    homepage    = "https://bob.build";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = [ "zuzuleinen" ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f02222830f17..cd929ec6a265 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -274,8 +274,6 @@ with pkgs;
 
   authz0 = callPackage ../tools/security/authz0 { };
 
-  auth0-cli = callPackage ../tools/admin/auth0-cli { };
-
   atomic-operator = callPackage ../tools/security/atomic-operator { };
 
   avro-tools = callPackage ../development/tools/avro-tools { };
@@ -304,8 +302,6 @@ with pkgs;
 
   breakpad = callPackage ../development/misc/breakpad { };
 
-  brev-cli = callPackage ../development/misc/brev-cli { };
-
   buf = callPackage ../development/tools/buf { };
 
   buf-language-server = callPackage ../development/tools/buf-language-server { };
@@ -1160,10 +1156,6 @@ with pkgs;
 
   afpfs-ng = callPackage ../tools/filesystems/afpfs-ng { };
 
-  afsctool = callPackage ../tools/filesystems/afsctool {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
   agate = callPackage ../servers/gemini/agate {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -2189,8 +2181,6 @@ with pkgs;
 
   crystfel-headless = callPackage ../applications/science/physics/crystfel { withGui = false; };
 
-  cyberchef = callPackage ../tools/misc/cyberchef { };
-
   cw = callPackage ../tools/admin/cw { };
 
   ec2-api-tools = callPackage ../tools/virtualization/ec2-api-tools { };
@@ -2217,11 +2207,6 @@ with pkgs;
     client = true;
   };
 
-  amule-web = amule.override {
-    monolithic = false;
-    httpServer = true;
-  };
-
   antennas = nodePackages.antennas;
 
   apg = callPackage ../tools/security/apg { };
@@ -2602,8 +2587,6 @@ with pkgs;
 
   harvid = callPackage ../tools/video/harvid { };
 
-  headset = callPackage ../applications/audio/headset { };
-
   hilbish = callPackage ../shells/hilbish { };
 
   hime = callPackage ../tools/inputmethods/hime {};
@@ -3058,8 +3041,6 @@ with pkgs;
 
   boringtun = callPackage ../tools/networking/boringtun { };
 
-  book-summary = callPackage ../tools/text/book-summary { };
-
   bookstack = callPackage ../servers/web-apps/bookstack { };
 
   # Upstream recommends qt5.12 and it doesn't build with qt5.15
@@ -3656,8 +3637,6 @@ with pkgs;
 
   dokuwiki = callPackage ../servers/web-apps/dokuwiki { };
 
-  dolibarr = callPackage ../servers/web-apps/dolibarr { };
-
   doppler = callPackage ../tools/security/doppler {};
 
   dosage = callPackage ../applications/graphics/dosage { };
@@ -3765,8 +3744,6 @@ with pkgs;
 
   ent = callPackage ../tools/misc/ent { };
 
-  entwine = callPackage ../applications/graphics/entwine { };
-
   envconsul = callPackage ../tools/system/envconsul { };
 
   envsubst = callPackage ../tools/misc/envsubst { };
@@ -3777,9 +3754,7 @@ with pkgs;
 
   eschalot = callPackage ../tools/security/eschalot { };
 
-  espanso = callPackage ../applications/office/espanso {
-    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation;
-  };
+  espanso = callPackage ../applications/office/espanso { };
 
   esphome = callPackage ../tools/misc/esphome { };
 
@@ -7123,8 +7098,6 @@ with pkgs;
 
   grin = callPackage ../tools/text/grin { };
 
-  gyb = callPackage ../tools/backup/gyb { };
-
   igrep = callPackage ../tools/text/igrep {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -7679,8 +7652,6 @@ with pkgs;
   ipfs-migrator-unwrapped = callPackage ../applications/networking/ipfs-migrator/unwrapped.nix { };
   ipfs-migrator = callPackage ../applications/networking/ipfs-migrator { };
 
-  ipfs-upload-client = callPackage ../applications/networking/ipfs-upload-client { };
-
   ipget = callPackage ../applications/networking/ipget { };
 
   i-pi = with python3Packages; toPythonApplication i-pi;
@@ -8733,8 +8704,6 @@ with pkgs;
 
   mandoc = callPackage ../tools/misc/mandoc { };
 
-  mangareader = libsForQt5.callPackage ../applications/graphics/mangareader { };
-
   mangohud = callPackage ../tools/graphics/mangohud {
     libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
     mangohud32 = pkgsi686Linux.mangohud;
@@ -9259,8 +9228,6 @@ with pkgs;
 
   nitrogen = callPackage ../tools/X11/nitrogen {};
 
-  smart-wallpaper = callPackage ../tools/X11/smart-wallpaper { };
-
   nms = callPackage ../tools/misc/nms { };
 
   nomachine-client = callPackage ../tools/admin/nomachine-client { };
@@ -9891,8 +9858,6 @@ with pkgs;
 
   pingtcp = callPackage ../tools/networking/pingtcp { };
 
-  pingu = callPackage ../tools/networking/pingu { };
-
   pinnwand = callPackage ../servers/pinnwand { };
 
   pinsel = callPackage ../tools/misc/pinsel { };
@@ -10556,8 +10521,6 @@ with pkgs;
 
   rrdtool = callPackage ../tools/misc/rrdtool { };
 
-  rscw = callPackage ../applications/radio/rscw { };
-
   rset = callPackage ../tools/admin/rset { };
 
   rshijack = callPackage ../tools/networking/rshijack { };
@@ -11312,8 +11275,6 @@ with pkgs;
 
   swaks = callPackage ../tools/networking/swaks { };
 
-  swiftbar = callPackage ../os-specific/darwin/swiftbar { };
-
   swiften = callPackage ../development/libraries/swiften { };
 
   squeekboard = callPackage ../applications/accessibility/squeekboard { };
@@ -12641,8 +12602,6 @@ with pkgs;
 
   zplug = callPackage ../shells/zsh/zplug { };
 
-  zi = callPackage ../shells/zsh/zi {};
-
   zinit = callPackage ../shells/zsh/zinit {} ;
 
   zint = qt6Packages.callPackage ../development/libraries/zint { };
@@ -15432,8 +15391,6 @@ with pkgs;
 
   avr8burnomat = callPackage ../development/misc/avr8-burn-omat { };
 
-  cppreference-doc = callPackage ../development/misc/cppreference-doc { };
-
   sourceFromHead = callPackage ../build-support/source-from-head-fun.nix {};
 
   jruby = callPackage ../development/interpreters/jruby { };
@@ -15845,6 +15802,9 @@ with pkgs;
     wxGTK = wxGTK30;
   };
 
+  bob  = callPackage ../development/tools/build-managers/bob { };
+
+
   buck = callPackage ../development/tools/build-managers/buck { };
 
   build2 = callPackage ../development/tools/build-managers/build2 {
@@ -16505,10 +16465,7 @@ with pkgs;
   ftjam = callPackage ../development/tools/build-managers/jam/ftjam.nix { };
 
   javacc = callPackage ../development/tools/parsing/javacc {
-    # Upstream doesn't support anything newer than Java 8.
-    # https://github.com/javacc/javacc/blob/c708628423b71ce8bc3b70143fa5b6a2b7362b3a/README.md#building-javacc-from-source
     jdk = jdk8;
-    jre = jre8;
   };
 
   jbake = callPackage ../development/tools/jbake { };
@@ -20193,8 +20150,8 @@ with pkgs;
     withUtils = false;
   });
 
-  libva-minimal = callPackage ../development/libraries/libva { minimal = true; };
-  libva = libva-minimal.override { minimal = false; };
+  libva = callPackage ../development/libraries/libva { };
+  libva-minimal = libva.override { minimal = true; };
   libva-utils = callPackage ../development/libraries/libva/utils.nix { };
 
   libva1 = callPackage ../development/libraries/libva/1.nix { };
@@ -22699,8 +22656,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  ferretdb = callPackage ../servers/nosql/ferretdb { };
-
   felix = callPackage ../servers/felix { };
 
   felix_remoteshell = callPackage ../servers/felix/remoteshell.nix { };
@@ -23441,7 +23396,6 @@ with pkgs;
   prometheus-unbound-exporter = callPackage ../servers/monitoring/prometheus/unbound-exporter.nix {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
-  prometheus-v2ray-exporter = callPackage ../servers/monitoring/prometheus/v2ray-exporter.nix { };
   prometheus-varnish-exporter = callPackage ../servers/monitoring/prometheus/varnish-exporter.nix { };
   prometheus-wireguard-exporter = callPackage ../servers/monitoring/prometheus/wireguard-exporter.nix {
     inherit (darwin.apple_sdk.frameworks) Security;
@@ -24819,8 +24773,6 @@ with pkgs;
 
   statifier = callPackage ../os-specific/linux/statifier { };
 
-  swiftdefaultapps = callPackage ../os-specific/darwin/swiftdefaultapps { };
-
   sysdig = callPackage ../os-specific/linux/sysdig {
     kernel = null;
   }; # sysdig is a client, for a driver look at linuxPackagesFor
@@ -25743,8 +25695,6 @@ with pkgs;
 
   orbitron = callPackage ../data/fonts/orbitron { };
 
-  orbuculum = callPackage ../development/embedded/orbuculum { };
-
   orchis-theme = callPackage ../data/themes/orchis-theme { };
 
   orion = callPackage ../data/themes/orion {};
@@ -28385,8 +28335,6 @@ with pkgs;
 
   swaynag-battery = callPackage ../applications/misc/swaynag-battery {};
 
-  swayest-workstyle = callPackage ../applications/window-managers/sway/swayest-workstyle { };
-
   tiramisu = callPackage ../applications/misc/tiramisu { };
 
   rlaunch = callPackage ../applications/misc/rlaunch {
@@ -28399,8 +28347,6 @@ with pkgs;
 
   wayshot = callPackage ../tools/misc/wayshot { };
 
-  waylevel = callPackage ../tools/misc/waylevel { };
-
   wbg = callPackage ../applications/misc/wbg { };
 
   hikari = callPackage ../applications/window-managers/hikari {
@@ -32552,8 +32498,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  terra-station = callPackage ../applications/blockchains/terra-station { };
-
   tessera = callPackage ../applications/blockchains/tessera { };
 
   vertcoin  = libsForQt514.callPackage ../applications/blockchains/vertcoin {
@@ -34130,8 +34074,6 @@ with pkgs;
 
   inormalize = callPackage ../applications/science/biology/inormalize { };
 
-  iqtree = callPackage ../applications/science/biology/iqtree { };
-
   itsx = callPackage ../applications/science/biology/itsx { };
 
   iv = callPackage ../applications/science/biology/iv {
@@ -34272,8 +34214,6 @@ with pkgs;
 
   sc2-headless = callPackage ../applications/science/machine-learning/sc2-headless { };
 
-  uarmsolver = callPackage ../applications/science/machine-learning/uarmsolver { };
-
   ### SCIENCE/MATH
 
   _4ti2  = callPackage ../applications/science/math/4ti2 { };
@@ -34822,8 +34762,6 @@ with pkgs;
 
   csxcad = callPackage ../applications/science/electronics/csxcad { };
 
-  dataexplorer = callPackage ../applications/science/electronics/dataexplorer { };
-
   diylc = callPackage ../applications/science/electronics/diylc { };
 
   flatcam = callPackage ../applications/science/electronics/flatcam { };
@@ -36170,8 +36108,6 @@ with pkgs;
 
   uacme = callPackage ../tools/admin/uacme { };
 
-  ufiformat = callPackage ../tools/system/ufiformat { };
-
   ums = callPackage ../servers/ums { };
 
   unityhub = callPackage ../development/tools/unityhub { };
@@ -36192,8 +36128,6 @@ with pkgs;
 
   vault = callPackage ../tools/security/vault { };
 
-  vault-medusa = callPackage ../tools/security/vault-medusa { };
-
   vault-bin = callPackage ../tools/security/vault/vault-bin.nix { };
 
   vaultenv = haskell.lib.justStaticExecutables haskellPackages.vaultenv;
