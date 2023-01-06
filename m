From: "Rommel MARTINEZ" <rommel.martinez@astn-group.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs: clean up
Date: Fri, 06 Jan 2023 09:31:48 +0000
Message-ID: <209278.patch.9ae7ed9ea31e@nixpkgs.nixlore.dev>
In-Reply-To: <209278@nixpkgs.nixlore.dev>
References: <209278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209278/commits/9ae7ed9ea31ea0620042a0fe1679ebf7546ea5ab
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  4 +-
 pkgs/applications/misc/deco/default.nix       | 35 ----------------
 pkgs/applications/misc/emem/default.nix       | 39 ------------------
 pkgs/applications/misc/pell/default.nix       | 40 -------------------
 pkgs/applications/misc/pt/default.nix         |  2 +-
 .../misc/translate-shell/default.nix          |  2 +-
 pkgs/applications/misc/usync/default.nix      | 33 ---------------
 .../browsers/qutebrowser/default.nix          |  2 +-
 .../networking/cluster/minikube/default.nix   |  2 +-
 .../networking/p2p/deluge/default.nix         |  2 +-
 .../p2p/rakshasa-rtorrent/default.nix         |  2 +-
 .../p2p/rakshasa-rtorrent/libtorrent.nix      |  2 +-
 pkgs/applications/office/calligra/default.nix |  2 +-
 .../linux/consoletools/default.nix            |  2 +-
 pkgs/top-level/all-packages.nix               |  8 ----
 15 files changed, 11 insertions(+), 166 deletions(-)
 delete mode 100644 pkgs/applications/misc/deco/default.nix
 delete mode 100644 pkgs/applications/misc/emem/default.nix
 delete mode 100644 pkgs/applications/misc/pell/default.nix
 delete mode 100644 pkgs/applications/misc/usync/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5ef20edab1af..9faed6cc5e38 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3933,10 +3933,10 @@
     }];
   };
   ebzzry = {
-    email = "ebzzry@ebzzry.io";
+    email = "rommel.martinez@astn-group.com";
     github = "ebzzry";
     githubId = 7875;
-    name = "Rommel Martinez";
+    name = "Rommel MARTINEZ";
   };
   edanaher = {
     email = "nixos@edanaher.net";
diff --git a/pkgs/applications/misc/deco/default.nix b/pkgs/applications/misc/deco/default.nix
deleted file mode 100644
index b19f3f38dac7..000000000000
--- a/pkgs/applications/misc/deco/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, scsh, feh, xorg }:
-
-stdenv.mkDerivation rec {
-  pname = "deco";
-  version = "unstable-2019-04-03";
-
-  src = fetchFromGitHub {
-    owner = "ebzzry";
-    repo = pname;
-    rev = "dd8ec7905bc85d085eb2ee3bddabea451054288c";
-    sha256 = "sha256-/3GeNvWOCRPOYTUbodXDUxR5QVDEyx6x2Jt5PxsPdvk=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ${pname} $out/bin
-    chmod +x $out/bin/${pname}
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/bin/deco --replace "/usr/bin/env scsh" "${scsh}/bin/scsh"
-    substituteInPlace $out/bin/deco --replace "feh" "${feh}/bin/feh"
-    substituteInPlace $out/bin/deco --replace "xdpyinfo" "${xorg.xdpyinfo}/bin/xdpyinfo"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/ebzzry/deco";
-    description = "A simple root image setter";
-    license = licenses.mit;
-    maintainers = [ maintainers.ebzzry ];
-    platforms = platforms.unix;
-  };
-
-  dontBuild = true;
-}
diff --git a/pkgs/applications/misc/emem/default.nix b/pkgs/applications/misc/emem/default.nix
deleted file mode 100644
index 77a8adc69257..000000000000
--- a/pkgs/applications/misc/emem/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchurl, jdk }:
-
-stdenv.mkDerivation rec {
-  pname = "emem";
-  version = "0.2.50";
-
-  inherit jdk;
-
-  src = fetchurl {
-    url = "https://github.com/ebzzry/${pname}/releases/download/v${version}/${pname}.jar";
-    sha256 = "18x3s3jrph8k3pc75jgwkfqazygpsx93zjxx68zms58my17cybh1";
-  };
-
-  dontUnpack = true;
-
-  buildPhase = ''
-    mkdir -p $out/bin $out/share/java
-  '';
-
-  installPhase = ''
-    cp $src $out/share/java/${pname}.jar
-
-    cat > $out/bin/${pname} << EOF
-#! $SHELL
-$jdk/bin/java -jar $out/share/java/${pname}.jar "\$@"
-EOF
-
-    chmod +x $out/bin/${pname}
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/ebzzry/emem";
-    description = "A trivial Markdown to HTML converter";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.epl10;
-    maintainers = [ maintainers.ebzzry ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/applications/misc/pell/default.nix b/pkgs/applications/misc/pell/default.nix
deleted file mode 100644
index 0b21de1e91e0..000000000000
--- a/pkgs/applications/misc/pell/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, scsh, sox, libnotify }:
-
-stdenv.mkDerivation rec {
-  pname = "pell";
-  version = "0.0.4";
-
-  src = fetchFromGitHub {
-    owner = "ebzzry";
-    repo = pname;
-    rev = "f251625ece6bb5517227970287119e7d2dfcea8b";
-    sha256 = "0k8m1lv2kyrs8fylxmbgxg3jn65g57frf2bndc82gkr5svwb554a";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share
-    cp pell $out/bin
-    cp resources/online.mp3 $out/share
-    cp resources/offline.mp3 $out/share
-    chmod +x $out/bin/pell
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/bin/pell --replace "/usr/bin/env scsh" "${scsh}/bin/scsh"
-    substituteInPlace $out/bin/pell --replace "(play " "(${sox}/bin/play "
-    substituteInPlace $out/bin/pell --replace "(notify-send " "(${libnotify}/bin/notify-send "
-    substituteInPlace $out/bin/pell --replace "/usr/share/pell/online.mp3" "$out/share/online.mp3"
-    substituteInPlace $out/bin/pell --replace "/usr/share/pell/offline.mp3" "$out/share/offline.mp3"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/ebzzry/pell";
-    description = "A simple host availability monitor";
-    license = licenses.mit;
-    maintainers = [ maintainers.ebzzry ];
-    platforms = platforms.unix;
-  };
-
-  dontBuild = true;
-}
diff --git a/pkgs/applications/misc/pt/default.nix b/pkgs/applications/misc/pt/default.nix
index ef490702a672..69b07e5786ca 100644
--- a/pkgs/applications/misc/pt/default.nix
+++ b/pkgs/applications/misc/pt/default.nix
@@ -11,7 +11,7 @@ bundlerApp {
     description = "Minimalist command-line Pivotal Tracker client";
     homepage    = "http://www.github.com/raul/pt";
     license     = licenses.mit;
-    maintainers = with maintainers; [ ebzzry manveru nicknovitski ];
+    maintainers = with maintainers; [ manveru nicknovitski ];
     platforms   = platforms.unix;
   };
 }
diff --git a/pkgs/applications/misc/translate-shell/default.nix b/pkgs/applications/misc/translate-shell/default.nix
index 5791efb9a995..c305ce804d70 100644
--- a/pkgs/applications/misc/translate-shell/default.nix
+++ b/pkgs/applications/misc/translate-shell/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.soimort.org/translate-shell";
     description = "Command-line translator using Google Translate, Bing Translator, Yandex.Translate, and Apertium";
     license = licenses.unlicense;
-    maintainers = with maintainers; [ ebzzry infinisil ];
+    maintainers = with maintainers; [ infinisil ];
     mainProgram = "trans";
     platforms = platforms.unix;
   };
diff --git a/pkgs/applications/misc/usync/default.nix b/pkgs/applications/misc/usync/default.nix
deleted file mode 100644
index cf51a53e7139..000000000000
--- a/pkgs/applications/misc/usync/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, scsh, rsync, unison }:
-
-stdenv.mkDerivation rec {
-  pname = "usync";
-  version = "0.0.3";
-
-  src = fetchFromGitHub {
-    owner = "ebzzry";
-    repo = "usync";
-    rev = "99f11b0c196a81843f55ca3456abcb85149b6d51";
-    sha256 = "16i1q8f0jmfd43rb8d70l2b383vr5ib4kh7iq3yd345q7xjz9c2j";
-  };
-
-  installPhase = ''
-    install -m 555 -Dt $out/bin $pname
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/bin/$pname --replace "/usr/bin/env scsh" "${scsh}/bin/scsh"
-    substituteInPlace $out/bin/$pname --replace "(rsync " "(${rsync}/bin/rsync "
-    substituteInPlace $out/bin/$pname --replace "(unison " "(${unison}/bin/unison "
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/ebzzry/usync";
-    description = "A simple site-to-site synchronization tool";
-    license = licenses.mit;
-    maintainers = [ maintainers.ebzzry ];
-    platforms = platforms.unix;
-  };
-
-  dontBuild = true;
-}
diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index a3bddd44fedb..7f73a6d1354b 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -153,6 +153,6 @@ buildPythonApplication {
     description = "Keyboard-focused browser with a minimal GUI";
     license     = licenses.gpl3Plus;
     platforms   = if enableWideVine then [ "x86_64-linux" ] else backendPackage.meta.platforms;
-    maintainers = with maintainers; [ jagajaga rnhmjoj ebzzry dotlambda nrdxp ];
+    maintainers = with maintainers; [ jagajaga rnhmjoj dotlambda nrdxp ];
   };
 }
diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
index 997b52434b82..cda37edac5c0 100644
--- a/pkgs/applications/networking/cluster/minikube/default.nix
+++ b/pkgs/applications/networking/cluster/minikube/default.nix
@@ -49,7 +49,7 @@ buildGoModule rec {
     homepage = "https://minikube.sigs.k8s.io";
     description = "A tool that makes it easy to run Kubernetes locally";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ebzzry copumpkin vdemeester atkinschang Chili-Man ];
+    maintainers = with maintainers; [ copumpkin vdemeester atkinschang Chili-Man ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index b5bb12da0ec5..d8ca2a02295c 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -91,7 +91,7 @@ let
         description = "Torrent client";
         homepage = "https://deluge-torrent.org";
         license = licenses.gpl3Plus;
-        maintainers = with maintainers; [ domenkozar ebzzry ];
+        maintainers = with maintainers; [ domenkozar ];
         platforms = platforms.all;
       };
     };
diff --git a/pkgs/applications/networking/p2p/rakshasa-rtorrent/default.nix b/pkgs/applications/networking/p2p/rakshasa-rtorrent/default.nix
index fa459137f199..13dec354f1e6 100644
--- a/pkgs/applications/networking/p2p/rakshasa-rtorrent/default.nix
+++ b/pkgs/applications/networking/p2p/rakshasa-rtorrent/default.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     homepage = "https://rakshasa.github.io/rtorrent/";
     description = "An ncurses client for libtorrent, ideal for use with screen, tmux, or dtach";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ebzzry codyopel ];
+    maintainers = with maintainers; [ codyopel ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/applications/networking/p2p/rakshasa-rtorrent/libtorrent.nix b/pkgs/applications/networking/p2p/rakshasa-rtorrent/libtorrent.nix
index fff4cbb36cf6..d18e82f142c1 100644
--- a/pkgs/applications/networking/p2p/rakshasa-rtorrent/libtorrent.nix
+++ b/pkgs/applications/networking/p2p/rakshasa-rtorrent/libtorrent.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/rakshasa/libtorrent";
     description = "A BitTorrent library written in C++ for *nix, with focus on high performance and good code";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ebzzry codyopel ];
+    maintainers = with maintainers; [ codyopel ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/applications/office/calligra/default.nix b/pkgs/applications/office/calligra/default.nix
index 57b23ea95d16..50e901b1775d 100644
--- a/pkgs/applications/office/calligra/default.nix
+++ b/pkgs/applications/office/calligra/default.nix
@@ -86,7 +86,7 @@ mkDerivation rec {
       vector graphics.
     '';
     homepage = "https://www.calligra.org/";
-    maintainers = with maintainers; [ ebzzry zraexy ];
+    maintainers = with maintainers; [ zraexy ];
     platforms = platforms.linux;
     license = with licenses; [ gpl2 lgpl2 ];
   };
diff --git a/pkgs/os-specific/linux/consoletools/default.nix b/pkgs/os-specific/linux/consoletools/default.nix
index 8def013b956f..0a003b481df1 100644
--- a/pkgs/os-specific/linux/consoletools/default.nix
+++ b/pkgs/os-specific/linux/consoletools/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     description = "A set of tools for joysticks and serial peripherals";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ pSub ebzzry ];
+    maintainers = with maintainers; [ ebzzry ];
 
     longDescription = ''
       The included tools are:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44e4475033d5..59268a75534c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6854,8 +6854,6 @@ with pkgs;
 
   emborg = python3Packages.callPackage ../development/python-modules/emborg { };
 
-  emem = callPackage ../applications/misc/emem { };
-
   empty = callPackage ../tools/misc/empty { };
 
   emulsion = callPackage ../applications/graphics/emulsion {
@@ -8172,8 +8170,6 @@ with pkgs;
 
   deckmaster = callPackage ../applications/misc/deckmaster { };
 
-  deco = callPackage ../applications/misc/deco { };
-
   decoder = callPackage ../tools/security/decoder { };
 
   icoutils = callPackage ../tools/graphics/icoutils { };
@@ -10486,8 +10482,6 @@ with pkgs;
 
   peep = callPackage ../tools/misc/peep { };
 
-  pell = callPackage ../applications/misc/pell { };
-
   perccli = callPackage ../tools/misc/perccli { };
 
   perceptualdiff = callPackage ../tools/graphics/perceptualdiff { };
@@ -12669,8 +12663,6 @@ with pkgs;
 
   ustreamer = callPackage ../applications/video/ustreamer { };
 
-  usync = callPackage ../applications/misc/usync { };
-
   uwc = callPackage ../tools/text/uwc { };
 
   uwsgi = callPackage ../servers/uwsgi { };
