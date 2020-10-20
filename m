From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] treewide: add editorCommand passthru
Date: Tue, 20 Oct 2020 08:07:38 +0000
Message-ID: <101127.patch.d207c4ef5cf9@nixpkgs.nixlore.dev>
In-Reply-To: <101127@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127/commits/d207c4ef5cf972e4335351671fc41ba3a41acc46
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new passthru to all text editor derivations, analogous to
the shellPath passthru, containing a string suitable to be used as the
$EDITOR environment variable. Editors that daemonise by default are
passed flags that stop them from doing so.

This covers every single text editor in nixpkgs. IDEs were not given
such treatment, with the rationale that they are intended to be used
for editing entire projects - and often can't be configured to open
single files or disable daemonisation. Similarly, task-specific text
editors (such as Markdown editors) were skipped.
---
 pkgs/applications/editors/amp/default.nix            | 2 ++
 pkgs/applications/editors/atom/default.nix           | 2 ++
 pkgs/applications/editors/bluefish/default.nix       | 2 ++
 pkgs/applications/editors/deadpixi-sam/default.nix   | 2 ++
 pkgs/applications/editors/dit/default.nix            | 2 ++
 pkgs/applications/editors/ed/default.nix             | 2 ++
 pkgs/applications/editors/edbrowse/default.nix       | 2 ++
 pkgs/applications/editors/edit/default.nix           | 3 ++-
 pkgs/applications/editors/elvis/default.nix          | 2 ++
 pkgs/applications/editors/emacs/generic.nix          | 2 ++
 pkgs/applications/editors/featherpad/default.nix     | 2 ++
 pkgs/applications/editors/fte/default.nix            | 2 ++
 pkgs/applications/editors/geany/default.nix          | 2 ++
 pkgs/applications/editors/howl/default.nix           | 3 ++-
 pkgs/applications/editors/jedit/default.nix          | 2 ++
 pkgs/applications/editors/joe/default.nix            | 2 ++
 pkgs/applications/editors/jupp/default.nix           | 2 ++
 pkgs/applications/editors/kakoune/default.nix        | 2 ++
 pkgs/applications/editors/kakoune/wrapper.nix        | 4 ++++
 pkgs/applications/editors/kibi/default.nix           | 2 ++
 pkgs/applications/editors/leafpad/default.nix        | 2 ++
 pkgs/applications/editors/lite/default.nix           | 2 ++
 pkgs/applications/editors/mg/default.nix             | 2 ++
 pkgs/applications/editors/micro/default.nix          | 2 ++
 pkgs/applications/editors/mle/default.nix            | 2 ++
 pkgs/applications/editors/moe/default.nix            | 2 ++
 pkgs/applications/editors/nano/default.nix           | 2 ++
 pkgs/applications/editors/ne/default.nix             | 2 ++
 pkgs/applications/editors/nedit/default.nix          | 2 ++
 pkgs/applications/editors/neovim/default.nix         | 2 ++
 pkgs/applications/editors/neovim/gnvim/default.nix   | 2 ++
 pkgs/applications/editors/neovim/gnvim/wrapper.nix   | 5 +++--
 pkgs/applications/editors/neovim/qt.nix              | 4 +++-
 pkgs/applications/editors/neovim/wrapper.nix         | 5 ++++-
 pkgs/applications/editors/notepadqq/default.nix      | 2 ++
 pkgs/applications/editors/nvi/default.nix            | 2 ++
 pkgs/applications/editors/scite/default.nix          | 2 ++
 pkgs/applications/editors/sublime/2/default.nix      | 2 ++
 pkgs/applications/editors/sublime/3/common.nix       | 2 ++
 pkgs/applications/editors/tecoc/default.nix          | 2 ++
 pkgs/applications/editors/textadept/10/default.nix   | 2 ++
 pkgs/applications/editors/vim/common.nix             | 2 ++
 pkgs/applications/editors/vim/configurable.nix       | 2 +-
 pkgs/applications/editors/vim/default.nix            | 2 +-
 pkgs/applications/editors/vim/vimacs.nix             | 2 ++
 pkgs/applications/editors/vis/default.nix            | 2 ++
 pkgs/applications/editors/viw/default.nix            | 2 ++
 pkgs/applications/editors/vscode/generic.nix         | 1 +
 pkgs/applications/editors/vscode/with-extensions.nix | 2 +-
 pkgs/applications/editors/wily/default.nix           | 2 ++
 pkgs/applications/editors/zile/default.nix           | 2 ++
 pkgs/applications/kde/kate.nix                       | 2 ++
 pkgs/desktops/gnome-3/apps/gedit/default.nix         | 2 ++
 pkgs/os-specific/linux/busybox/default.nix           | 2 ++
 54 files changed, 110 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/amp/default.nix b/pkgs/applications/editors/amp/default.nix
index 9be6d56ab345..a7a916015b47 100644
--- a/pkgs/applications/editors/amp/default.nix
+++ b/pkgs/applications/editors/amp/default.nix
@@ -28,4 +28,6 @@ rustPlatform.buildRustPackage rec {
     maintainers = [ maintainers.sb0 ];
     platforms = platforms.unix;
   };
+
+  passthru.editorCommand = "amp";
 }
diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index 35640965c6fa..62dfd2bd011b 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -88,5 +88,7 @@ let
       maintainers = with maintainers; [ offline ysndr ];
       platforms = platforms.x86_64;
     };
+
+    passthru.editorCommand = "${pname} -w";
   };
 in stdenv.lib.mapAttrs common versions
diff --git a/pkgs/applications/editors/bluefish/default.nix b/pkgs/applications/editors/bluefish/default.nix
index c7ac671c15bf..ae55f9c1ecf4 100644
--- a/pkgs/applications/editors/bluefish/default.nix
+++ b/pkgs/applications/editors/bluefish/default.nix
@@ -21,4 +21,6 @@ stdenv.mkDerivation rec {
     maintainers = [maintainers.vbgl];
     platforms = platforms.all;
   };
+
+  passthru.editorCommand = "bluefish";
 }
diff --git a/pkgs/applications/editors/deadpixi-sam/default.nix b/pkgs/applications/editors/deadpixi-sam/default.nix
index 65ec43939127..e4661fc83d00 100644
--- a/pkgs/applications/editors/deadpixi-sam/default.nix
+++ b/pkgs/applications/editors/deadpixi-sam/default.nix
@@ -33,4 +33,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ ramkromberg ];
     platforms = with platforms; unix;
   };
+
+  passthru.editorCommand = "sam";
 }
diff --git a/pkgs/applications/editors/dit/default.nix b/pkgs/applications/editors/dit/default.nix
index e89267d04c50..3c816b788fca 100644
--- a/pkgs/applications/editors/dit/default.nix
+++ b/pkgs/applications/editors/dit/default.nix
@@ -25,4 +25,6 @@ stdenv.mkDerivation rec {
     platforms = with platforms; linux;
     maintainers = with maintainers; [ davidak ];
   };
+
+  passthru.editorCommand = "dit";
 }
diff --git a/pkgs/applications/editors/ed/default.nix b/pkgs/applications/editors/ed/default.nix
index 0fb48203b2f2..352d1845a765 100644
--- a/pkgs/applications/editors/ed/default.nix
+++ b/pkgs/applications/editors/ed/default.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (rec {
     maintainers = [ ];
     platforms = stdenv.lib.platforms.unix;
   };
+
+  passthru.editorCommand = "ed";
 } // stdenv.lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
   # This may be moved above during a stdenv rebuild.
   preConfigure = ''
diff --git a/pkgs/applications/editors/edbrowse/default.nix b/pkgs/applications/editors/edbrowse/default.nix
index c43640b65245..178f14faa865 100644
--- a/pkgs/applications/editors/edbrowse/default.nix
+++ b/pkgs/applications/editors/edbrowse/default.nix
@@ -38,4 +38,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ schmitthenner vrthra equirosa ];
     platforms = platforms.linux;
   };
+
+  passthru.editorCommand = "edbrowse";
 }
diff --git a/pkgs/applications/editors/edit/default.nix b/pkgs/applications/editors/edit/default.nix
index 052206002610..72aa6bb4bca7 100644
--- a/pkgs/applications/editors/edit/default.nix
+++ b/pkgs/applications/editors/edit/default.nix
@@ -36,5 +36,6 @@ stdenv.mkDerivation {
     maintainers = [ maintainers.vrthra ];
     platforms = platforms.linux;
   };
-}
 
+  passthru.editorCommand = "edit";
+}
diff --git a/pkgs/applications/editors/elvis/default.nix b/pkgs/applications/editors/elvis/default.nix
index 3a6c8c97b221..f8a9cd54cff6 100644
--- a/pkgs/applications/editors/elvis/default.nix
+++ b/pkgs/applications/editors/elvis/default.nix
@@ -43,4 +43,6 @@ stdenv.mkDerivation {
     description = "A vi clone for Unix and other operating systems";
     license = stdenv.lib.licenses.free;
   };
+
+  passthru.editorCommand = "elvis";
 }
diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index f2904f3e012b..650bd879052e 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -191,4 +191,6 @@ in stdenv.mkDerivation {
       separately.
     '';
   };
+
+  passthru.editorCommand = "emacs";
 }
diff --git a/pkgs/applications/editors/featherpad/default.nix b/pkgs/applications/editors/featherpad/default.nix
index 8343472fa70a..1d73f80a0d9c 100644
--- a/pkgs/applications/editors/featherpad/default.nix
+++ b/pkgs/applications/editors/featherpad/default.nix
@@ -20,4 +20,6 @@ mkDerivation rec {
     maintainers = [ maintainers.flosse ];
     license = licenses.gpl3;
   };
+
+  passthru.editorCommand = "fpad";
 }
diff --git a/pkgs/applications/editors/fte/default.nix b/pkgs/applications/editors/fte/default.nix
index f19a264c06a5..f73304f22a0c 100644
--- a/pkgs/applications/editors/fte/default.nix
+++ b/pkgs/applications/editors/fte/default.nix
@@ -26,4 +26,6 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.volth ];
     platforms = platforms.all;
   };
+
+  passthru.editorCommand = "fte";
 }
diff --git a/pkgs/applications/editors/geany/default.nix b/pkgs/applications/editors/geany/default.nix
index 124d4ee0417a..5539f77880a0 100644
--- a/pkgs/applications/editors/geany/default.nix
+++ b/pkgs/applications/editors/geany/default.nix
@@ -65,4 +65,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ frlan ];
     platforms = platforms.all;
   };
+
+  passthru.editorCommand = "geany -imnst";
 }
diff --git a/pkgs/applications/editors/howl/default.nix b/pkgs/applications/editors/howl/default.nix
index 975016d55417..cb348d3f6728 100644
--- a/pkgs/applications/editors/howl/default.nix
+++ b/pkgs/applications/editors/howl/default.nix
@@ -36,5 +36,6 @@ stdenv.mkDerivation rec {
     # LuaJIT and Howl builds fail for x86_64-darwin and aarch64-linux respectively
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
-}
 
+  passthru.editorCommand = "howl";
+}
diff --git a/pkgs/applications/editors/jedit/default.nix b/pkgs/applications/editors/jedit/default.nix
index 18fe236983ac..97a07b72894e 100644
--- a/pkgs/applications/editors/jedit/default.nix
+++ b/pkgs/applications/editors/jedit/default.nix
@@ -59,4 +59,6 @@ stdenv.mkDerivation {
     platforms = platforms.unix;
     maintainers = [ maintainers.vbgl ];
   };
+
+  passthru.editorCommand = "jedit";
 }
diff --git a/pkgs/applications/editors/joe/default.nix b/pkgs/applications/editors/joe/default.nix
index bb227512387d..f8a98873156c 100644
--- a/pkgs/applications/editors/joe/default.nix
+++ b/pkgs/applications/editors/joe/default.nix
@@ -15,4 +15,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     platforms = platforms.unix;
   };
+
+  passthru.editorCommand = "joe";
 }
diff --git a/pkgs/applications/editors/jupp/default.nix b/pkgs/applications/editors/jupp/default.nix
index 79db7b8a558a..009c15e4ee6a 100644
--- a/pkgs/applications/editors/jupp/default.nix
+++ b/pkgs/applications/editors/jupp/default.nix
@@ -39,4 +39,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl1;
     maintainers = with maintainers; [ AndersonTorres ];
   };
+
+  passthru.editorCommand = "jupp";
 }
diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
index f1f811066597..1dabaa7f601f 100644
--- a/pkgs/applications/editors/kakoune/default.nix
+++ b/pkgs/applications/editors/kakoune/default.nix
@@ -46,4 +46,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ vrthra ];
     platforms = platforms.unix;
   };
+
+  passthru.editorCommand = "kak";
 }
diff --git a/pkgs/applications/editors/kakoune/wrapper.nix b/pkgs/applications/editors/kakoune/wrapper.nix
index 7ac56d9cb1e0..3448f81257e1 100644
--- a/pkgs/applications/editors/kakoune/wrapper.nix
+++ b/pkgs/applications/editors/kakoune/wrapper.nix
@@ -28,4 +28,8 @@ in
     '';
 
     meta = kakoune.meta // { priority = (kakoune.meta.priority or 0) - 1; };
+
+    passthru = kakoune.passthru // {
+      unwrapped = kakoune;
+    };
   }
diff --git a/pkgs/applications/editors/kibi/default.nix b/pkgs/applications/editors/kibi/default.nix
index 7945dedc52e1..5e51be6cec6a 100644
--- a/pkgs/applications/editors/kibi/default.nix
+++ b/pkgs/applications/editors/kibi/default.nix
@@ -22,4 +22,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ robertodr ];
   };
+
+  passthru.editorCommand = "kibi";
 }
diff --git a/pkgs/applications/editors/leafpad/default.nix b/pkgs/applications/editors/leafpad/default.nix
index 94fa0be01737..effa0ab926fb 100644
--- a/pkgs/applications/editors/leafpad/default.nix
+++ b/pkgs/applications/editors/leafpad/default.nix
@@ -24,4 +24,6 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.flosse ];
     license = licenses.gpl3;
   };
+
+  passthru.editorCommand = "leafpad";
 }
diff --git a/pkgs/applications/editors/lite/default.nix b/pkgs/applications/editors/lite/default.nix
index 908ecf2bdd71..adba11a42e07 100644
--- a/pkgs/applications/editors/lite/default.nix
+++ b/pkgs/applications/editors/lite/default.nix
@@ -55,4 +55,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ filalex77 ];
     platforms = platforms.unix;
   };
+
+  passthru.editorCommand = "lite";
 }
diff --git a/pkgs/applications/editors/mg/default.nix b/pkgs/applications/editors/mg/default.nix
index ef6943001b9c..25ec4f186e13 100644
--- a/pkgs/applications/editors/mg/default.nix
+++ b/pkgs/applications/editors/mg/default.nix
@@ -29,4 +29,6 @@ stdenv.mkDerivation rec {
     license = licenses.publicDomain;
     platforms = platforms.all;
   };
+
+  passthru.editorCommand = "mg";
 }
diff --git a/pkgs/applications/editors/micro/default.nix b/pkgs/applications/editors/micro/default.nix
index f3506b0cb985..71621515f175 100644
--- a/pkgs/applications/editors/micro/default.nix
+++ b/pkgs/applications/editors/micro/default.nix
@@ -30,4 +30,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ dtzWill ];
   };
+
+  passthru.editorCommand = "micro";
 }
diff --git a/pkgs/applications/editors/mle/default.nix b/pkgs/applications/editors/mle/default.nix
index 692b82dc6887..6868f143557d 100644
--- a/pkgs/applications/editors/mle/default.nix
+++ b/pkgs/applications/editors/mle/default.nix
@@ -31,4 +31,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ adsr ];
   };
+
+  passthru.editorCommand = "mle";
 }
diff --git a/pkgs/applications/editors/moe/default.nix b/pkgs/applications/editors/moe/default.nix
index 060abda33d0d..f2de04337795 100644
--- a/pkgs/applications/editors/moe/default.nix
+++ b/pkgs/applications/editors/moe/default.nix
@@ -38,5 +38,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.unix;
   };
+
+  passthru.editorCommand = "moe";
 }
 # TODO: a configurable, global moerc file
diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
index 6909af712fa0..7a3ee469ce5c 100644
--- a/pkgs/applications/editors/nano/default.nix
+++ b/pkgs/applications/editors/nano/default.nix
@@ -53,4 +53,6 @@ in stdenv.mkDerivation rec {
     ];
     platforms = platforms.all;
   };
+
+  passthru.editorCommand = "nano";
 }
diff --git a/pkgs/applications/editors/ne/default.nix b/pkgs/applications/editors/ne/default.nix
index 4faf1e28b1cc..80f0c0fab736 100644
--- a/pkgs/applications/editors/ne/default.nix
+++ b/pkgs/applications/editors/ne/default.nix
@@ -33,4 +33,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     platforms = platforms.unix;
   };
+
+  passthru.editorCommand = "ne";
 }
diff --git a/pkgs/applications/editors/nedit/default.nix b/pkgs/applications/editors/nedit/default.nix
index e1d1fa3070a9..29cd262838ad 100644
--- a/pkgs/applications/editors/nedit/default.nix
+++ b/pkgs/applications/editors/nedit/default.nix
@@ -30,4 +30,6 @@ stdenv.mkDerivation rec {
     platforms = with platforms; linux ++ darwin;
     license = licenses.gpl2;
   };
+
+  passthru.editorCommand = "nedit";
 }
diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index b546aae790a7..7e1d0f10ef33 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -138,4 +138,6 @@ in
       maintainers = with maintainers; [ manveru rvolosatovs ma27 ];
       platforms   = platforms.unix;
     };
+
+    passthru.editorCommand = "nvim";
   }
diff --git a/pkgs/applications/editors/neovim/gnvim/default.nix b/pkgs/applications/editors/neovim/gnvim/default.nix
index e6166dd14b19..167a138d08b6 100644
--- a/pkgs/applications/editors/neovim/gnvim/default.nix
+++ b/pkgs/applications/editors/neovim/gnvim/default.nix
@@ -47,4 +47,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ minijackson ];
   };
+
+  passthru.editorCommand = "gnvim";
 }
diff --git a/pkgs/applications/editors/neovim/gnvim/wrapper.nix b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
index bb9930b6c718..e2f4ff06aa8b 100644
--- a/pkgs/applications/editors/neovim/gnvim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
@@ -32,8 +32,9 @@ stdenv.mkDerivation {
     makeWrapper
   ];
 
-  passthru.unwrapped = gnvim-unwrapped;
+  passthru = gnvim-unwrapped.passthru // {
+    unwrapped = gnvim-unwrapped;
+  };
 
   inherit (gnvim-unwrapped) meta;
 }
-
diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
index 323f08c23f87..1b57075fb0e6 100644
--- a/pkgs/applications/editors/neovim/qt.nix
+++ b/pkgs/applications/editors/neovim/qt.nix
@@ -45,6 +45,8 @@ let
       inherit (neovim.meta) platforms;
       inherit version;
     };
+
+    passthru.editorCommand = "nvim-qt --nofork";
   };
 in
   stdenv.mkDerivation {
@@ -73,7 +75,7 @@ in
       makeWrapper
     ];
 
-    passthru = {
+    passthru = unwrapped.passthru // {
       inherit unwrapped;
     };
 
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 111e84e63437..513d08e477e7 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -107,7 +107,6 @@ let
     preferLocalBuild = true;
 
     buildInputs = [makeWrapper];
-    passthru = { unwrapped = neovim; };
 
     meta = neovim.meta // {
       # To prevent builds on hydra
@@ -115,6 +114,10 @@ let
       # prefer wrapper over the package
       priority = (neovim.meta.priority or 0) - 1;
     };
+
+    passthru = neovim.passthru // {
+      unwrapped = neovim;
+    };
   };
 in
   lib.makeOverridable wrapper
diff --git a/pkgs/applications/editors/notepadqq/default.nix b/pkgs/applications/editors/notepadqq/default.nix
index cd4fe34ef33b..03f8ccafab28 100644
--- a/pkgs/applications/editors/notepadqq/default.nix
+++ b/pkgs/applications/editors/notepadqq/default.nix
@@ -38,4 +38,6 @@ mkDerivation rec {
     platforms = platforms.linux;
     maintainers = [ maintainers.rszibele ];
   };
+
+  passthru.editorCommand = "notepadqq";
 }
diff --git a/pkgs/applications/editors/nvi/default.nix b/pkgs/applications/editors/nvi/default.nix
index ed08954f8ba0..81074afef9e3 100644
--- a/pkgs/applications/editors/nvi/default.nix
+++ b/pkgs/applications/editors/nvi/default.nix
@@ -53,4 +53,6 @@ stdenv.mkDerivation {
     license = stdenv.lib.licenses.free;
     broken = true; # since 2020-02-08
   };
+
+  passthru.editorCommand = "vi";
 }
diff --git a/pkgs/applications/editors/scite/default.nix b/pkgs/applications/editors/scite/default.nix
index 4e92856fee24..2394b5655e08 100644
--- a/pkgs/applications/editors/scite/default.nix
+++ b/pkgs/applications/editors/scite/default.nix
@@ -30,4 +30,6 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
     maintainers = [ maintainers.rszibele ];
   };
+
+  passthru.editorCommand = "SciTE";
 }
diff --git a/pkgs/applications/editors/sublime/2/default.nix b/pkgs/applications/editors/sublime/2/default.nix
index b10008d0c499..edb992b132bc 100644
--- a/pkgs/applications/editors/sublime/2/default.nix
+++ b/pkgs/applications/editors/sublime/2/default.nix
@@ -62,4 +62,6 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.unfree;
     platforms = [ "x86_64-linux" "i686-linux" ];
   };
+
+  passthru.editorCommand = "sublime2 -w";
 }
diff --git a/pkgs/applications/editors/sublime/3/common.nix b/pkgs/applications/editors/sublime/3/common.nix
index 22c23280d17d..3a7c9c2eccf9 100644
--- a/pkgs/applications/editors/sublime/3/common.nix
+++ b/pkgs/applications/editors/sublime/3/common.nix
@@ -155,4 +155,6 @@ in stdenv.mkDerivation (rec {
     license = licenses.unfree;
     platforms = [ "x86_64-linux" "i686-linux" ];
   };
+
+  passthru.editorCommand = "subl -w";
 })
diff --git a/pkgs/applications/editors/tecoc/default.nix b/pkgs/applications/editors/tecoc/default.nix
index 3df13260d51f..d94b78ee0ac3 100644
--- a/pkgs/applications/editors/tecoc/default.nix
+++ b/pkgs/applications/editors/tecoc/default.nix
@@ -60,4 +60,6 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.AndersonTorres ];
     platforms = platforms.unix;
   };
+
+  passthru.editorCommand = "teco";
 }
diff --git a/pkgs/applications/editors/textadept/10/default.nix b/pkgs/applications/editors/textadept/10/default.nix
index 0456d013bbbe..2a7ba26e3096 100644
--- a/pkgs/applications/editors/textadept/10/default.nix
+++ b/pkgs/applications/editors/textadept/10/default.nix
@@ -48,4 +48,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ raskin mirrexagon ];
     platforms = platforms.linux;
   };
+
+  passthru.editorCommand = "textadept";
 }
diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index 4ae7600f4a1d..cddd590295b2 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -27,4 +27,6 @@ rec {
     maintainers = with maintainers; [ lovek323 equirosa ];
     platforms   = platforms.unix;
   };
+
+  passthru.editorCommand = "vim";
 }
diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
index aa8120470d14..efbc180ad08c 100644
--- a/pkgs/applications/editors/vim/configurable.nix
+++ b/pkgs/applications/editors/vim/configurable.nix
@@ -66,7 +66,7 @@ in stdenv.mkDerivation rec {
 
   pname = "vim_configurable";
 
-  inherit (common) version postPatch hardeningDisable enableParallelBuilding meta;
+  inherit (common) version postPatch hardeningDisable enableParallelBuilding meta passthru;
 
   src = builtins.getAttr source {
     default = common.src; # latest release
diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index 95d2076153cb..fed2d622aa09 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -15,7 +15,7 @@ in
 stdenv.mkDerivation {
   pname = "vim";
 
-  inherit (common) version src postPatch hardeningDisable enableParallelBuilding meta;
+  inherit (common) version src postPatch hardeningDisable enableParallelBuilding meta passthru;
 
   nativeBuildInputs = [ gettext pkgconfig ];
   buildInputs = [ ncurses ]
diff --git a/pkgs/applications/editors/vim/vimacs.nix b/pkgs/applications/editors/vim/vimacs.nix
index d067b4181213..d1853d501bd5 100644
--- a/pkgs/applications/editors/vim/vimacs.nix
+++ b/pkgs/applications/editors/vim/vimacs.nix
@@ -31,4 +31,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with stdenv.lib.maintainers; [ millerjason ];
   };
+
+  passthru.editorCommand = "vm";
 }
diff --git a/pkgs/applications/editors/vis/default.nix b/pkgs/applications/editors/vis/default.nix
index 5191b916b6c5..1f8933b789cf 100644
--- a/pkgs/applications/editors/vis/default.nix
+++ b/pkgs/applications/editors/vis/default.nix
@@ -68,4 +68,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ vrthra ramkromberg ];
     platforms = platforms.unix;
   };
+
+  passthru.editorCommand = "vis";
 }
diff --git a/pkgs/applications/editors/viw/default.nix b/pkgs/applications/editors/viw/default.nix
index 4025bf252b30..2c7ea90cb2e1 100644
--- a/pkgs/applications/editors/viw/default.nix
+++ b/pkgs/applications/editors/viw/default.nix
@@ -27,4 +27,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ AndersonTorres ];
   };
+
+  passthru.editorCommand = "viw";
 }
diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index d0933905bcd1..41d0a20342f9 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -16,6 +16,7 @@ in
     inherit pname version src sourceRoot;
 
     passthru = {
+      editorCommand = "${executableName} -w";
       inherit executableName;
     };
 
diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index c30b52782ef3..025902086a7f 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -60,7 +60,7 @@ runCommand "${wrappedPkgName}-with-extensions-${wrappedPkgVersion}" {
   buildInputs = [ vscode makeWrapper ];
   dontPatchELF = true;
   dontStrip = true;
-  meta = vscode.meta;
+  inherit (vscode) meta passthru;
 } ''
   mkdir -p "$out/bin"
   mkdir -p "$out/share/applications"
diff --git a/pkgs/applications/editors/wily/default.nix b/pkgs/applications/editors/wily/default.nix
index ac741599bdab..5a0ce71752d5 100644
--- a/pkgs/applications/editors/wily/default.nix
+++ b/pkgs/applications/editors/wily/default.nix
@@ -24,4 +24,6 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.vrthra ];
     platforms = platforms.unix;
   };
+
+  passthru.editorCommand = "wily";
 }
diff --git a/pkgs/applications/editors/zile/default.nix b/pkgs/applications/editors/zile/default.nix
index c7c57a9e3ef8..ea95e3986a80 100644
--- a/pkgs/applications/editors/zile/default.nix
+++ b/pkgs/applications/editors/zile/default.nix
@@ -53,4 +53,6 @@ stdenv.mkDerivation rec {
 
     platforms = platforms.unix;
   };
+
+  passthru.editorCommand = "zile";
 }
diff --git a/pkgs/applications/kde/kate.nix b/pkgs/applications/kde/kate.nix
index e0d0273efde1..921f223c2792 100644
--- a/pkgs/applications/kde/kate.nix
+++ b/pkgs/applications/kde/kate.nix
@@ -33,4 +33,6 @@ mkDerivation {
     knewstuff
   ];
   propagatedUserEnvPkgs = [ konsole ];
+
+  passthru.editorCommand = "kate --startanon";
 }
diff --git a/pkgs/desktops/gnome-3/apps/gedit/default.nix b/pkgs/desktops/gnome-3/apps/gedit/default.nix
index 78dc7623e34e..8f63c5e5d390 100644
--- a/pkgs/desktops/gnome-3/apps/gedit/default.nix
+++ b/pkgs/desktops/gnome-3/apps/gedit/default.nix
@@ -65,6 +65,8 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = false;
 
   passthru = {
+    editorCommand = "gedit -s";
+
     updateScript = gnome3.updateScript {
       packageName = "gedit";
       attrPath = "gnome3.gedit";
diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 599754129b43..99aa12103ab1 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -141,4 +141,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     priority = 10;
   };
+
+  passthru.editorCommand = "vi";
 }
