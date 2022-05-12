From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: move unstable suffix from pname to version
Date: Thu, 12 May 2022 14:02:42 +0000
Message-ID: <172704.patch.3d35ea4f67c0@nixpkgs.nixlore.dev>
In-Reply-To: <172704@nixpkgs.nixlore.dev>
References: <172704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172704/commits/3d35ea4f67c0fb827c1cf6037f82a1927a654e1f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are currently two conventions for naming derivations that build not from
upstream release, but from arbitrary git commit -- either

{ pname = "foo-unstable"; version = "1970-01-01"; }

or

{ pname = "foo"; version = "unstable-1970-01-01"; }

Both of them result in same output path name, but second version is blessed by
nixpkgs manual. This commit mechanically converts packages that use first
convention to use second convention in cases when ${version} is not referenced
anywhere else in default.nix

=> https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming
---
 pkgs/applications/audio/fmsynth/default.nix            |  4 ++--
 pkgs/applications/audio/pd-plugins/gem/default.nix     |  4 ++--
 pkgs/applications/audio/spotifywm/default.nix          |  4 ++--
 pkgs/applications/editors/deadpixi-sam/default.nix     |  4 ++--
 pkgs/applications/graphics/hello-wayland/default.nix   |  4 ++--
 pkgs/applications/misc/dmenu/wayland.nix               |  4 ++--
 pkgs/applications/misc/volnoti/default.nix             |  4 ++--
 pkgs/applications/networking/cluster/prow/default.nix  |  4 ++--
 .../pidgin-plugins/purple-matrix/default.nix           |  4 ++--
 .../pidgin-plugins/purple-slack/default.nix            |  4 ++--
 .../networking/mailreaders/hasmail/default.nix         |  4 ++--
 pkgs/applications/networking/mkchromecast/default.nix  |  4 ++--
 pkgs/applications/networking/p2p/storrent/default.nix  |  4 ++--
 pkgs/applications/science/biology/platypus/default.nix |  4 ++--
 pkgs/applications/science/logic/drat-trim/default.nix  |  4 ++--
 .../git-and-tools/git-appraise/default.nix             |  4 ++--
 pkgs/applications/video/xscast/default.nix             |  4 ++--
 pkgs/applications/window-managers/sway/lock-fancy.nix  |  4 ++--
 pkgs/data/documentation/nginx-doc/default.nix          |  4 ++--
 pkgs/data/documentation/scheme-manpages/default.nix    |  4 ++--
 pkgs/data/misc/shared-mime-info/default.nix            |  4 ++--
 pkgs/development/compilers/wcc/default.nix             |  4 ++--
 pkgs/development/libraries/SDL_gpu/default.nix         |  4 ++--
 pkgs/development/libraries/cxx-prettyprint/default.nix |  4 ++--
 pkgs/development/libraries/libfive/default.nix         |  4 ++--
 pkgs/development/libraries/liblastfm/default.nix       |  4 ++--
 .../libraries/openexrid-unstable/default.nix           |  4 ++--
 pkgs/development/libraries/optparse-bash/default.nix   |  4 ++--
 pkgs/development/libraries/qmltermwidget/default.nix   |  4 ++--
 pkgs/development/libraries/sonic/default.nix           |  4 ++--
 pkgs/development/libraries/tl-expected/default.nix     |  4 ++--
 pkgs/development/libraries/unibilium/default.nix       |  4 ++--
 pkgs/development/libraries/xcb-util-cursor/HEAD.nix    |  4 ++--
 pkgs/development/misc/resholve/oildev.nix              | 10 +++++-----
 pkgs/development/mobile/adb-sync/default.nix           |  4 ++--
 pkgs/development/perl-modules/ham/default.nix          |  4 ++--
 pkgs/development/python-modules/openant/default.nix    |  4 ++--
 pkgs/development/python-modules/qreactor/default.nix   |  4 ++--
 pkgs/development/tools/analysis/evmdis/default.nix     |  4 ++--
 pkgs/development/tools/build-managers/kati/default.nix |  4 ++--
 pkgs/development/tools/check/default.nix               |  4 ++--
 pkgs/development/tools/deadcode/default.nix            |  4 ++--
 pkgs/development/tools/gocode/default.nix              |  4 ++--
 pkgs/development/tools/gogetdoc/default.nix            |  4 ++--
 pkgs/development/tools/iferr/default.nix               |  4 ++--
 pkgs/development/tools/ineffassign/default.nix         |  4 ++--
 pkgs/development/tools/maligned/default.nix            |  4 ++--
 pkgs/development/tools/mpfshell/default.nix            |  4 ++--
 pkgs/development/tools/reftools/default.nix            |  4 ++--
 pkgs/development/tools/unconvert/default.nix           |  4 ++--
 pkgs/development/tools/vndr/default.nix                |  4 ++--
 pkgs/games/among-sus/default.nix                       |  4 ++--
 pkgs/misc/stabber/default.nix                          |  4 ++--
 pkgs/os-specific/linux/flashbench/default.nix          |  4 ++--
 pkgs/os-specific/linux/gpu-switch/default.nix          |  4 ++--
 pkgs/os-specific/linux/wlgreet/default.nix             |  4 ++--
 .../monitoring/prometheus/mikrotik-exporter.nix        |  4 ++--
 pkgs/servers/shairplay/default.nix                     |  4 ++--
 pkgs/servers/sql/postgresql/ext/smlar.nix              |  4 ++--
 pkgs/shells/dgsh/default.nix                           |  4 ++--
 pkgs/shells/mrsh/default.nix                           |  4 ++--
 pkgs/shells/zsh/fzf-zsh/default.nix                    |  4 ++--
 pkgs/shells/zsh/lambda-mod-zsh-theme/default.nix       |  4 ++--
 pkgs/tools/compression/bzip2/1_1.nix                   |  4 ++--
 pkgs/tools/filesystems/apfs-fuse/default.nix           |  4 ++--
 pkgs/tools/graphics/lepton/default.nix                 |  4 ++--
 pkgs/tools/inputmethods/skk/skk-dicts/default.nix      |  4 ++--
 pkgs/tools/misc/capture/default.nix                    |  4 ++--
 pkgs/tools/misc/dvtm/unstable.nix                      |  4 ++--
 pkgs/tools/misc/pb_cli/default.nix                     |  4 ++--
 pkgs/tools/misc/sd-mux-ctrl/default.nix                |  4 ++--
 pkgs/tools/misc/sonota/default.nix                     |  4 ++--
 pkgs/tools/misc/tewisay/default.nix                    |  4 ++--
 pkgs/tools/misc/xprite-editor/default.nix              |  4 ++--
 pkgs/tools/misc/xsel/default.nix                       |  4 ++--
 pkgs/tools/security/medusa/default.nix                 |  4 ++--
 pkgs/tools/system/systemd-journal2gelf/default.nix     |  4 ++--
 pkgs/tools/wayland/wshowkeys/default.nix               |  4 ++--
 78 files changed, 159 insertions(+), 159 deletions(-)

diff --git a/pkgs/applications/audio/fmsynth/default.nix b/pkgs/applications/audio/fmsynth/default.nix
index 57b4bec50adb..e87a1e80b54d 100644
--- a/pkgs/applications/audio/fmsynth/default.nix
+++ b/pkgs/applications/audio/fmsynth/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, gtkmm2, lv2, lvtk, pkg-config }:
 stdenv.mkDerivation {
-  pname = "fmsynth-unstable";
-  version = "2015-02-07";
+  pname = "fmsynth";
+  version = "unstable-2015-02-07";
   src = fetchFromGitHub {
     owner = "Themaister";
     repo = "libfmsynth";
diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
index aeb58911623b..326830a5c17a 100644
--- a/pkgs/applications/audio/pd-plugins/gem/default.nix
+++ b/pkgs/applications/audio/pd-plugins/gem/default.nix
@@ -14,8 +14,8 @@
  }:
 
 stdenv.mkDerivation rec {
-  pname = "gem-unstable";
-  version = "2020-09-22";
+  pname = "gem";
+  version = "unstable-2020-09-22";
 
   src = fetchFromGitHub {
     owner = "umlaeute";
diff --git a/pkgs/applications/audio/spotifywm/default.nix b/pkgs/applications/audio/spotifywm/default.nix
index 2241db126b81..5b1f2726b4b9 100644
--- a/pkgs/applications/audio/spotifywm/default.nix
+++ b/pkgs/applications/audio/spotifywm/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, spotify, xorg, runtimeShell }:
 stdenv.mkDerivation {
-  pname = "spotifywm-unstable";
-  version = "2016-11-28";
+  pname = "spotifywm";
+  version = "unstable-2016-11-28";
 
   src = fetchFromGitHub {
     owner  = "dasJ";
diff --git a/pkgs/applications/editors/deadpixi-sam/default.nix b/pkgs/applications/editors/deadpixi-sam/default.nix
index 4321119156e0..48117af50bcd 100644
--- a/pkgs/applications/editors/deadpixi-sam/default.nix
+++ b/pkgs/applications/editors/deadpixi-sam/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, freetype, libX11, libXi, libXt, libXft }:
 
 stdenv.mkDerivation rec {
-  pname = "deadpixi-sam-unstable";
-  version = "2020-07-14";
+  pname = "deadpixi-sam";
+  version = "unstable-2020-07-14";
 
   src = fetchFromGitHub {
     owner = "deadpixi";
diff --git a/pkgs/applications/graphics/hello-wayland/default.nix b/pkgs/applications/graphics/hello-wayland/default.nix
index b11e2be9daf6..a68fc2888f24 100644
--- a/pkgs/applications/graphics/hello-wayland/default.nix
+++ b/pkgs/applications/graphics/hello-wayland/default.nix
@@ -3,8 +3,8 @@
 }:
 
 stdenv.mkDerivation {
-  pname = "hello-wayland-unstable";
-  version = "2020-07-27";
+  pname = "hello-wayland";
+  version = "unstable-2020-07-27";
 
   src = fetchFromGitHub {
     owner = "emersion";
diff --git a/pkgs/applications/misc/dmenu/wayland.nix b/pkgs/applications/misc/dmenu/wayland.nix
index 6b8f92ddb1c2..5a1a7bb7c96d 100644
--- a/pkgs/applications/misc/dmenu/wayland.nix
+++ b/pkgs/applications/misc/dmenu/wayland.nix
@@ -4,8 +4,8 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "dmenu-wayland-unstable";
-  version = "2020-07-06";
+  pname = "dmenu-wayland";
+  version = "unstable-2020-07-06";
 
   src = fetchFromGitHub {
     owner = "nyyManni";
diff --git a/pkgs/applications/misc/volnoti/default.nix b/pkgs/applications/misc/volnoti/default.nix
index d70918f2e7ce..efc380866f5a 100644
--- a/pkgs/applications/misc/volnoti/default.nix
+++ b/pkgs/applications/misc/volnoti/default.nix
@@ -3,8 +3,8 @@
 , dbus-glib, autoreconfHook, wrapGAppsHook }:
 
 stdenv.mkDerivation {
-  pname = "volnoti-unstable";
-  version = "2013-09-23";
+  pname = "volnoti";
+  version = "unstable-2013-09-23";
 
   src = fetchFromGitHub {
     owner = "davidbrazdil";
diff --git a/pkgs/applications/networking/cluster/prow/default.nix b/pkgs/applications/networking/cluster/prow/default.nix
index b1ea88a11a33..14efb9fce12b 100644
--- a/pkgs/applications/networking/cluster/prow/default.nix
+++ b/pkgs/applications/networking/cluster/prow/default.nix
@@ -1,8 +1,8 @@
 { buildGoModule, fetchFromGitHub, lib }:
 
 buildGoModule rec {
-  pname = "prow-unstable";
-  version = "2020-04-01";
+  pname = "prow";
+  version = "unstable-2020-04-01";
   rev = "32e3b5ce7695fb622381421653db436cb57b47c5";
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix
index 9845491f235d..63edaa37ea6c 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, pidgin, json-glib, glib, http-parser, sqlite, olm, libgcrypt } :
 
 stdenv.mkDerivation rec {
-  pname = "purple-matrix-unstable";
-  version = "2019-06-06";
+  pname = "purple-matrix";
+  version = "unstable-2019-06-06";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
index 9f5f9a2bda1e..f5da71d6e313 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, pidgin, pkg-config }:
 
 stdenv.mkDerivation {
-  pname = "purple-slack-unstable";
-  version = "2020-09-22";
+  pname = "purple-slack";
+  version = "unstable-2020-09-22";
 
   src = fetchFromGitHub {
     owner = "dylex";
diff --git a/pkgs/applications/networking/mailreaders/hasmail/default.nix b/pkgs/applications/networking/mailreaders/hasmail/default.nix
index c039febb6d7c..c7861bfaa14b 100644
--- a/pkgs/applications/networking/mailreaders/hasmail/default.nix
+++ b/pkgs/applications/networking/mailreaders/hasmail/default.nix
@@ -9,8 +9,8 @@
 }:
 
 buildGoModule rec {
-  pname = "hasmail-unstable";
-  version = "2019-08-24";
+  pname = "hasmail";
+  version = "unstable-2019-08-24";
 
   src = fetchFromGitHub {
     owner = "jonhoo";
diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
index ec2857753d7e..169e89d6124b 100644
--- a/pkgs/applications/networking/mkchromecast/default.nix
+++ b/pkgs/applications/networking/mkchromecast/default.nix
@@ -27,8 +27,8 @@ let packages = [
 
 in
 python3Packages.buildPythonApplication rec {
-  pname = "mkchromecast-unstable";
-  version = "2020-10-17";
+  pname = "mkchromecast";
+  version = "unstable-2020-10-17";
 
   src = fetchFromGitHub rec {
     owner = "muammar";
diff --git a/pkgs/applications/networking/p2p/storrent/default.nix b/pkgs/applications/networking/p2p/storrent/default.nix
index 4c96200cc686..c653700dbbe3 100644
--- a/pkgs/applications/networking/p2p/storrent/default.nix
+++ b/pkgs/applications/networking/p2p/storrent/default.nix
@@ -1,8 +1,8 @@
 { lib, buildGoModule, fetchFromGitHub }:
 
 buildGoModule rec {
-  pname = "storrent-unstable";
-  version = "2021-10-10";
+  pname = "storrent";
+  version = "unstable-2021-10-10";
 
   src = fetchFromGitHub {
     owner = "jech";
diff --git a/pkgs/applications/science/biology/platypus/default.nix b/pkgs/applications/science/biology/platypus/default.nix
index d602395b8757..93194cda210e 100644
--- a/pkgs/applications/science/biology/platypus/default.nix
+++ b/pkgs/applications/science/biology/platypus/default.nix
@@ -3,8 +3,8 @@
 let python = python27.withPackages (ps: with ps; [ cython ]);
 
 in stdenv.mkDerivation {
-  pname = "platypus-unstable";
-  version = "2018-07-22";
+  pname = "platypus";
+  version = "unstable-2018-07-22";
 
   src = fetchFromGitHub {
     owner = "andyrimmer";
diff --git a/pkgs/applications/science/logic/drat-trim/default.nix b/pkgs/applications/science/logic/drat-trim/default.nix
index c58a29dc2894..580c7c014b41 100644
--- a/pkgs/applications/science/logic/drat-trim/default.nix
+++ b/pkgs/applications/science/logic/drat-trim/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation {
-  pname = "drat-trim-unstable";
-  version = "2020-06-05";
+  pname = "drat-trim";
+  version = "unstable-2020-06-05";
 
   src = fetchFromGitHub {
     owner = "marijnheule";
diff --git a/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix b/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix
index 33580712932c..011eb42051d3 100644
--- a/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix
@@ -1,8 +1,8 @@
 { lib, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  pname = "git-appraise-unstable";
-  version = "2018-02-26";
+  pname = "git-appraise";
+  version = "unstable-2018-02-26";
   rev = "2414523905939525559e4b2498c5597f86193b61";
 
   goPackagePath = "github.com/google/git-appraise";
diff --git a/pkgs/applications/video/xscast/default.nix b/pkgs/applications/video/xscast/default.nix
index f3b44bf7c6aa..20153c7aa2f9 100644
--- a/pkgs/applications/video/xscast/default.nix
+++ b/pkgs/applications/video/xscast/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, makeWrapper, ffmpeg, imagemagick, dzen2, xorg }:
 
 stdenv.mkDerivation {
-  pname = "xscast-unstable";
-  version = "2016-07-26";
+  pname = "xscast";
+  version = "unstable-2016-07-26";
 
   src = fetchFromGitHub {
     owner = "KeyboardFire";
diff --git a/pkgs/applications/window-managers/sway/lock-fancy.nix b/pkgs/applications/window-managers/sway/lock-fancy.nix
index 8ca1dd778775..7aba839ae0ff 100644
--- a/pkgs/applications/window-managers/sway/lock-fancy.nix
+++ b/pkgs/applications/window-managers/sway/lock-fancy.nix
@@ -15,8 +15,8 @@ let
     wmctrl
   ];
 in stdenv.mkDerivation rec {
-  pname = "swaylock-fancy-unstable";
-  version = "2021-10-11";
+  pname = "swaylock-fancy";
+  version = "unstable-2021-10-11";
 
   src = fetchFromGitHub {
     owner = "Big-B";
diff --git a/pkgs/data/documentation/nginx-doc/default.nix b/pkgs/data/documentation/nginx-doc/default.nix
index c367912d6f98..4fa6627a9692 100644
--- a/pkgs/data/documentation/nginx-doc/default.nix
+++ b/pkgs/data/documentation/nginx-doc/default.nix
@@ -7,8 +7,8 @@
 # In other words, documentation does not necessary matches capabilities of
 # $out/bin/nginx, but we have no better options.
 stdenv.mkDerivation {
-  pname = "nginx-doc-unstable";
-  version = "2022-05-05";
+  pname = "nginx-doc";
+  version = "unstable-2022-05-05";
   src = fetchhg {
     url = "https://hg.nginx.org/nginx.org";
     rev = "a3aee2697d4e";
diff --git a/pkgs/data/documentation/scheme-manpages/default.nix b/pkgs/data/documentation/scheme-manpages/default.nix
index aaa7007d0262..3870682ce04f 100644
--- a/pkgs/data/documentation/scheme-manpages/default.nix
+++ b/pkgs/data/documentation/scheme-manpages/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  pname = "scheme-manpages-unstable";
-  version = "2022-04-21";
+  pname = "scheme-manpages";
+  version = "unstable-2022-04-21";
 
   src = fetchFromGitHub {
     owner = "schemedoc";
diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
index a2d2849bac1e..deb4bf4bc6f1 100644
--- a/pkgs/data/misc/shared-mime-info/default.nix
+++ b/pkgs/data/misc/shared-mime-info/default.nix
@@ -13,8 +13,8 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "shared-mime-info-unstable";
-  version = "2021-12-03";
+  pname = "shared-mime-info";
+  version = "unstable-2021-12-03";
 
   outputs = [ "out" "dev" ];
 
diff --git a/pkgs/development/compilers/wcc/default.nix b/pkgs/development/compilers/wcc/default.nix
index 644e9ad646a8..24bb263c68c7 100644
--- a/pkgs/development/compilers/wcc/default.nix
+++ b/pkgs/development/compilers/wcc/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, capstone, libbfd, libelf, libiberty, readline }:
 
 stdenv.mkDerivation {
-  pname = "wcc-unstable";
-  version = "2018-04-05";
+  pname = "wcc";
+  version = "unstable-2018-04-05";
 
   src = fetchFromGitHub {
     owner = "endrazine";
diff --git a/pkgs/development/libraries/SDL_gpu/default.nix b/pkgs/development/libraries/SDL_gpu/default.nix
index dc52e6afeea7..b15640f7eb63 100644
--- a/pkgs/development/libraries/SDL_gpu/default.nix
+++ b/pkgs/development/libraries/SDL_gpu/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, cmake, SDL2, libGLU }:
 
 stdenv.mkDerivation {
-  pname = "SDL_gpu-unstable";
-  version = "2019-01-24";
+  pname = "SDL_gpu";
+  version = "unstable-2019-01-24";
 
   src = fetchFromGitHub {
     owner = "grimfang4";
diff --git a/pkgs/development/libraries/cxx-prettyprint/default.nix b/pkgs/development/libraries/cxx-prettyprint/default.nix
index f632fca714cf..640384422f52 100644
--- a/pkgs/development/libraries/cxx-prettyprint/default.nix
+++ b/pkgs/development/libraries/cxx-prettyprint/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  pname = "cxx-prettyprint-unstable";
-  version = "2016-04-30";
+  pname = "cxx-prettyprint";
+  version = "unstable-2016-04-30";
   rev = "9ab26d228f2960f50b38ad37fe0159b7381f7533";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
index 00031e66bf50..89d742323039 100644
--- a/pkgs/development/libraries/libfive/default.nix
+++ b/pkgs/development/libraries/libfive/default.nix
@@ -14,8 +14,8 @@
 }:
 
 mkDerivation {
-  pname = "libfive-unstable";
-  version = "2020-02-15";
+  pname = "libfive";
+  version = "unstable-2020-02-15";
 
   src = fetchFromGitHub {
     owner = "libfive";
diff --git a/pkgs/development/libraries/liblastfm/default.nix b/pkgs/development/libraries/liblastfm/default.nix
index 68658d20ba6d..dbbc39d124e7 100644
--- a/pkgs/development/libraries/liblastfm/default.nix
+++ b/pkgs/development/libraries/liblastfm/default.nix
@@ -3,8 +3,8 @@
 , darwin }:
 
 stdenv.mkDerivation rec {
-  pname = "liblastfm-unstable";
-  version = "2019-08-23";
+  pname = "liblastfm";
+  version = "unstable-2019-08-23";
 
   src = fetchFromGitHub {
     owner = "lastfm";
diff --git a/pkgs/development/libraries/openexrid-unstable/default.nix b/pkgs/development/libraries/openexrid-unstable/default.nix
index 47b2f6395478..897d8e12aedf 100644
--- a/pkgs/development/libraries/openexrid-unstable/default.nix
+++ b/pkgs/development/libraries/openexrid-unstable/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, re2, openfx, zlib, ilmbase, libGLU, libGL, openexr }:
 
 stdenv.mkDerivation {
-  pname = "openexrid-unstable";
-  version = "2017-09-17";
+  pname = "openexrid";
+  version = "unstable-2017-09-17";
 
   src = fetchFromGitHub {
     owner = "MercenariesEngineering";
diff --git a/pkgs/development/libraries/optparse-bash/default.nix b/pkgs/development/libraries/optparse-bash/default.nix
index 811458ed187c..1cf74f102f26 100644
--- a/pkgs/development/libraries/optparse-bash/default.nix
+++ b/pkgs/development/libraries/optparse-bash/default.nix
@@ -8,8 +8,8 @@
 }:
 
 stdenvNoCC.mkDerivation {
-  pname = "optparse-bash-unstable";
-  version = "2021-06-13";
+  pname = "optparse-bash";
+  version = "unstable-2021-06-13";
 
   src = fetchFromGitHub {
     owner = "nk412";
diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
index bd6ebbd8e375..c863c5a4971f 100644
--- a/pkgs/development/libraries/qmltermwidget/default.nix
+++ b/pkgs/development/libraries/qmltermwidget/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, qtbase, qtquick1, qmake, qtmultimedia, utmp, fetchpatch }:
 
 stdenv.mkDerivation {
-  version = "2018-11-24";
-  pname = "qmltermwidget-unstable";
+  version = "unstable-2018-11-24";
+  pname = "qmltermwidget";
 
   src = fetchFromGitHub {
     repo = "qmltermwidget";
diff --git a/pkgs/development/libraries/sonic/default.nix b/pkgs/development/libraries/sonic/default.nix
index ba3164db11aa..088fa497df0a 100644
--- a/pkgs/development/libraries/sonic/default.nix
+++ b/pkgs/development/libraries/sonic/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, fftw, installShellFiles }:
 
 stdenv.mkDerivation {
-  pname = "sonic-unstable";
-  version = "2020-12-27";
+  pname = "sonic";
+  version = "unstable-2020-12-27";
 
   src = fetchFromGitHub {
     owner = "waywardgeek";
diff --git a/pkgs/development/libraries/tl-expected/default.nix b/pkgs/development/libraries/tl-expected/default.nix
index c7cb92440ee8..84804971692b 100644
--- a/pkgs/development/libraries/tl-expected/default.nix
+++ b/pkgs/development/libraries/tl-expected/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, cmake }:
 
 stdenv.mkDerivation rec {
-  pname = "tl-expected-unstable";
-  version = "2019-11-11"; # 5 commits ahead of version 1.0.0
+  pname = "tl-expected";
+  version = "unstable-2019-11-11"; # 5 commits ahead of version 1.0.0
 
   src = fetchFromGitHub {
     owner = "TartanLlama";
diff --git a/pkgs/development/libraries/unibilium/default.nix b/pkgs/development/libraries/unibilium/default.nix
index f5fd4f82bae2..06a5d8f7889f 100644
--- a/pkgs/development/libraries/unibilium/default.nix
+++ b/pkgs/development/libraries/unibilium/default.nix
@@ -1,9 +1,9 @@
 { stdenv, lib, fetchFromGitHub, libtool, pkg-config, perl, ncurses }:
 
 stdenv.mkDerivation rec {
-  pname = "unibilium-unstable";
+  pname = "unibilium";
 
-  version = "20190811";
+  version = "unstable-20190811";
 
   src = fetchFromGitHub {
     owner = "neovim";
diff --git a/pkgs/development/libraries/xcb-util-cursor/HEAD.nix b/pkgs/development/libraries/xcb-util-cursor/HEAD.nix
index 92796b4116c4..8ff7e99aba17 100644
--- a/pkgs/development/libraries/xcb-util-cursor/HEAD.nix
+++ b/pkgs/development/libraries/xcb-util-cursor/HEAD.nix
@@ -2,8 +2,8 @@
 , xorg, gnum4, libxcb, gperf }:
 
 stdenv.mkDerivation {
-  pname = "xcb-util-cursor-0.1.1-3-unstable";
-  version = "2017-04-05";
+  pname = "xcb-util-cursor-0.1.1-3";
+  version = "unstable-2017-04-05";
 
   src = fetchgit {
     url    = "http://anongit.freedesktop.org/git/xcb/util-cursor.git";
diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
index 7f51342fbde9..b6c473502cc0 100644
--- a/pkgs/development/misc/resholve/oildev.nix
+++ b/pkgs/development/misc/resholve/oildev.nix
@@ -18,7 +18,7 @@
 rec {
   re2c = stdenv.mkDerivation rec {
     pname = "re2c";
-    version = "1.0.3";
+    version = "unstable-1.0.3";
     sourceRoot = "${src.name}/re2c";
     src = fetchFromGitHub {
       owner = "skvadrik";
@@ -33,8 +33,8 @@ rec {
   };
 
   py-yajl = python27Packages.buildPythonPackage rec {
-    pname = "oil-pyyajl-unstable";
-    version = "2019-12-05";
+    pname = "oil-pyyajl";
+    version = "unstable-2019-12-05";
     src = fetchFromGitHub {
       owner = "oilshell";
       repo = "py-yajl";
@@ -52,8 +52,8 @@ rec {
     This creates one without disturbing upstream too much.
   */
   oildev = python27Packages.buildPythonPackage rec {
-    pname = "oildev-unstable";
-    version = "2021-07-14";
+    pname = "oildev";
+    version = "unstable-2021-07-14";
 
     src = fetchFromGitHub {
       owner = "oilshell";
diff --git a/pkgs/development/mobile/adb-sync/default.nix b/pkgs/development/mobile/adb-sync/default.nix
index c88ac5dbca5e..405de4a8ee81 100644
--- a/pkgs/development/mobile/adb-sync/default.nix
+++ b/pkgs/development/mobile/adb-sync/default.nix
@@ -3,8 +3,8 @@
 }:
 
 stdenv.mkDerivation {
-  pname = "adb-sync-unstable";
-  version = "2019-01-01";
+  pname = "adb-sync";
+  version = "unstable-2019-01-01";
 
   src = fetchFromGitHub {
     owner = "google";
diff --git a/pkgs/development/perl-modules/ham/default.nix b/pkgs/development/perl-modules/ham/default.nix
index 8b19c9404fe0..820db77c28b3 100644
--- a/pkgs/development/perl-modules/ham/default.nix
+++ b/pkgs/development/perl-modules/ham/default.nix
@@ -1,8 +1,8 @@
 { lib, buildPerlPackage, fetchFromGitHub, makeWrapper, openssh, GitRepository, URI, XMLMini }:
 
 buildPerlPackage {
-  pname = "ham-unstable";
-  version = "2020-09-09";
+  pname = "ham";
+  version = "unstable-2020-09-09";
 
   src = fetchFromGitHub {
     owner = "kernkonzept";
diff --git a/pkgs/development/python-modules/openant/default.nix b/pkgs/development/python-modules/openant/default.nix
index 71f699e0552a..467838427f65 100644
--- a/pkgs/development/python-modules/openant/default.nix
+++ b/pkgs/development/python-modules/openant/default.nix
@@ -5,8 +5,8 @@
 }:
 
 buildPythonPackage {
-  pname = "openant-unstable";
-  version = "2017-02-11";
+  pname = "openant";
+  version = "unstable-2017-02-11";
 
   src = fetchFromGitHub {
     owner = "Tigge";
diff --git a/pkgs/development/python-modules/qreactor/default.nix b/pkgs/development/python-modules/qreactor/default.nix
index dc2031c70287..7ba4f98a5def 100644
--- a/pkgs/development/python-modules/qreactor/default.nix
+++ b/pkgs/development/python-modules/qreactor/default.nix
@@ -8,8 +8,8 @@
 }:
 
 buildPythonPackage rec {
-  pname = "qreactor-unstable";
-  version = "2018-09-29";
+  pname = "qreactor";
+  version = "unstable-2018-09-29";
 
   src = fetchFromGitHub {
     owner = "frmdstryr";
diff --git a/pkgs/development/tools/analysis/evmdis/default.nix b/pkgs/development/tools/analysis/evmdis/default.nix
index 4061090b1828..e6f5df046f66 100644
--- a/pkgs/development/tools/analysis/evmdis/default.nix
+++ b/pkgs/development/tools/analysis/evmdis/default.nix
@@ -1,8 +1,8 @@
 { lib, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage {
-  pname = "evmdis-unstable";
-  version = "2018-03-23";
+  pname = "evmdis";
+  version = "unstable-2018-03-23";
   goPackagePath = "github.com/Arachnid/evmdis";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/tools/build-managers/kati/default.nix b/pkgs/development/tools/build-managers/kati/default.nix
index ed5923e74d0a..7c6da8b7a6b1 100644
--- a/pkgs/development/tools/build-managers/kati/default.nix
+++ b/pkgs/development/tools/build-managers/kati/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation {
-  pname = "kati-unstable";
-  version = "2019-09-23";
+  pname = "kati";
+  version = "unstable-2019-09-23";
 
   src = fetchFromGitHub {
     owner = "google";
diff --git a/pkgs/development/tools/check/default.nix b/pkgs/development/tools/check/default.nix
index a28124828f90..6e064d355636 100644
--- a/pkgs/development/tools/check/default.nix
+++ b/pkgs/development/tools/check/default.nix
@@ -4,8 +4,8 @@
 }:
 
 buildGoPackage rec {
-  pname = "check-unstable";
-  version = "2018-09-12";
+  pname = "check";
+  version = "unstable-2018-09-12";
   rev = "88db195993f8e991ad402754accd0635490769f9";
 
   goPackagePath = "gitlab.com/opennota/check";
diff --git a/pkgs/development/tools/deadcode/default.nix b/pkgs/development/tools/deadcode/default.nix
index c5074cd03776..9ca8697c8374 100644
--- a/pkgs/development/tools/deadcode/default.nix
+++ b/pkgs/development/tools/deadcode/default.nix
@@ -6,8 +6,8 @@
 # TODO(yl): should we package https://github.com/remyoudompheng/go-misc instead of
 # the standalone extract of deadcode from it?
 buildGoPackage rec {
-  pname = "deadcode-unstable";
-  version = "2016-07-24";
+  pname = "deadcode";
+  version = "unstable-2016-07-24";
   rev = "210d2dc333e90c7e3eedf4f2242507a8e83ed4ab";
 
   goPackagePath = "github.com/tsenart/deadcode";
diff --git a/pkgs/development/tools/gocode/default.nix b/pkgs/development/tools/gocode/default.nix
index 687b69cf2027..8ad54d448beb 100644
--- a/pkgs/development/tools/gocode/default.nix
+++ b/pkgs/development/tools/gocode/default.nix
@@ -1,8 +1,8 @@
 { lib, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  pname = "gocode-unstable";
-  version = "2020-04-06";
+  pname = "gocode";
+  version = "unstable-2020-04-06";
   rev = "4acdcbdea79de6b3dee1c637eca5cbea0fdbe37c";
 
   goPackagePath = "github.com/mdempsky/gocode";
diff --git a/pkgs/development/tools/gogetdoc/default.nix b/pkgs/development/tools/gogetdoc/default.nix
index 6f7c189ea9d2..26bbc1fbfc12 100644
--- a/pkgs/development/tools/gogetdoc/default.nix
+++ b/pkgs/development/tools/gogetdoc/default.nix
@@ -4,8 +4,8 @@
 }:
 
 buildGoModule rec {
-  pname = "gogetdoc-unstable";
-  version = "2019-02-28";
+  pname = "gogetdoc";
+  version = "unstable-2019-02-28";
   rev = "b37376c5da6aeb900611837098f40f81972e63e4";
 
   vendorSha256 = null;
diff --git a/pkgs/development/tools/iferr/default.nix b/pkgs/development/tools/iferr/default.nix
index 0e8f797f77ce..39adc04ae3fb 100644
--- a/pkgs/development/tools/iferr/default.nix
+++ b/pkgs/development/tools/iferr/default.nix
@@ -4,8 +4,8 @@
 }:
 
 buildGoPackage rec {
-  pname = "iferr-unstable";
-  version = "2018-06-15";
+  pname = "iferr";
+  version = "unstable-2018-06-15";
   rev = "bb332a3b1d9129b6486c7ddcb7030c11b05cfc88";
 
   goPackagePath = "github.com/koron/iferr";
diff --git a/pkgs/development/tools/ineffassign/default.nix b/pkgs/development/tools/ineffassign/default.nix
index 111048b562f3..beb6ed219efd 100644
--- a/pkgs/development/tools/ineffassign/default.nix
+++ b/pkgs/development/tools/ineffassign/default.nix
@@ -4,8 +4,8 @@
 }:
 
 buildGoPackage rec {
-  pname = "ineffassign-unstable";
-  version = "2018-09-09";
+  pname = "ineffassign";
+  version = "unstable-2018-09-09";
   rev = "1003c8bd00dc2869cb5ca5282e6ce33834fed514";
 
   goPackagePath = "github.com/gordonklaus/ineffassign";
diff --git a/pkgs/development/tools/maligned/default.nix b/pkgs/development/tools/maligned/default.nix
index 06cd23e40f4b..cb43e4f4f6b6 100644
--- a/pkgs/development/tools/maligned/default.nix
+++ b/pkgs/development/tools/maligned/default.nix
@@ -4,8 +4,8 @@
 }:
 
 buildGoPackage rec {
-  pname = "maligned-unstable";
-  version = "2018-07-07";
+  pname = "maligned";
+  version = "unstable-2018-07-07";
   rev = "6e39bd26a8c8b58c5a22129593044655a9e25959";
 
   goPackagePath = "github.com/mdempsky/maligned";
diff --git a/pkgs/development/tools/mpfshell/default.nix b/pkgs/development/tools/mpfshell/default.nix
index e8a2a9b89217..f6eecf0e2565 100644
--- a/pkgs/development/tools/mpfshell/default.nix
+++ b/pkgs/development/tools/mpfshell/default.nix
@@ -1,8 +1,8 @@
 { lib, python3Packages, fetchFromGitHub }:
 
 python3Packages.buildPythonPackage rec {
-  pname = "mpfshell-unstable";
-  version = "2020-04-11";
+  pname = "mpfshell";
+  version = "unstable-2020-04-11";
 
   src = fetchFromGitHub {
     owner = "wendlers";
diff --git a/pkgs/development/tools/reftools/default.nix b/pkgs/development/tools/reftools/default.nix
index 0e8371e4a015..a927cc16b2f4 100644
--- a/pkgs/development/tools/reftools/default.nix
+++ b/pkgs/development/tools/reftools/default.nix
@@ -4,8 +4,8 @@
 }:
 
 buildGoModule rec {
-  pname = "reftools-unstable";
-  version = "2019-12-21";
+  pname = "reftools";
+  version = "unstable-2019-12-21";
   rev = "65925cf013156409e591f7a1be4df96f640d02f4";
 
   vendorSha256 = null;
diff --git a/pkgs/development/tools/unconvert/default.nix b/pkgs/development/tools/unconvert/default.nix
index d3372ec1b6e3..772bc45b27c7 100644
--- a/pkgs/development/tools/unconvert/default.nix
+++ b/pkgs/development/tools/unconvert/default.nix
@@ -5,8 +5,8 @@
 }:
 
 buildGoPackage rec {
-  pname = "unconvert-unstable";
-  version = "2018-07-03";
+  pname = "unconvert";
+  version = "unstable-2018-07-03";
   rev = "1a9a0a0a3594e9363e49545fb6a4e24ac4c68b7b";
 
   goPackagePath = "github.com/mdempsky/unconvert";
diff --git a/pkgs/development/tools/vndr/default.nix b/pkgs/development/tools/vndr/default.nix
index d4e665adc414..38ae9a1fd2a1 100644
--- a/pkgs/development/tools/vndr/default.nix
+++ b/pkgs/development/tools/vndr/default.nix
@@ -1,8 +1,8 @@
 { lib, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  pname = "vndr-unstable";
-  version = "2020-07-28";
+  pname = "vndr";
+  version = "unstable-2020-07-28";
   rev = "f12b881cb8f081a5058408a58f429b9014833fc6";
 
   goPackagePath = "github.com/LK4D4/vndr";
diff --git a/pkgs/games/among-sus/default.nix b/pkgs/games/among-sus/default.nix
index be9ecc7adf57..21f45b995d73 100644
--- a/pkgs/games/among-sus/default.nix
+++ b/pkgs/games/among-sus/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromSourcehut, port ? "1234" }:
 
 stdenv.mkDerivation {
-  pname = "among-sus-unstable";
-  version = "2021-05-19";
+  pname = "among-sus";
+  version = "unstable-2021-05-19";
 
   src = fetchFromSourcehut {
     owner = "~martijnbraam";
diff --git a/pkgs/misc/stabber/default.nix b/pkgs/misc/stabber/default.nix
index eb0d6a4109d0..889ed283de77 100644
--- a/pkgs/misc/stabber/default.nix
+++ b/pkgs/misc/stabber/default.nix
@@ -5,8 +5,8 @@
 with lib;
 
 stdenv.mkDerivation {
-  pname = "stabber-unstable";
-  version = "2020-06-08";
+  pname = "stabber";
+  version = "unstable-2020-06-08";
 
   src = fetchFromGitHub {
     owner = "boothj5";
diff --git a/pkgs/os-specific/linux/flashbench/default.nix b/pkgs/os-specific/linux/flashbench/default.nix
index 619aea69aa64..d4f73c961e80 100644
--- a/pkgs/os-specific/linux/flashbench/default.nix
+++ b/pkgs/os-specific/linux/flashbench/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation {
-  pname = "flashbench-unstable";
-  version = "2020-01-23";
+  pname = "flashbench";
+  version = "unstable-2020-01-23";
 
   src = fetchFromGitHub {
     owner = "bradfa";
diff --git a/pkgs/os-specific/linux/gpu-switch/default.nix b/pkgs/os-specific/linux/gpu-switch/default.nix
index 17452a5e2446..6b44d690a050 100644
--- a/pkgs/os-specific/linux/gpu-switch/default.nix
+++ b/pkgs/os-specific/linux/gpu-switch/default.nix
@@ -1,8 +1,8 @@
 { stdenv, lib, fetchFromGitHub }:
 
 stdenv.mkDerivation {
-  pname = "gpu-switch-unstable";
-  version = "2017-04-28";
+  pname = "gpu-switch";
+  version = "unstable-2017-04-28";
   src = fetchFromGitHub {
     owner = "0xbb";
     repo = "gpu-switch";
diff --git a/pkgs/os-specific/linux/wlgreet/default.nix b/pkgs/os-specific/linux/wlgreet/default.nix
index 932aa47fd714..2570d4a6576a 100644
--- a/pkgs/os-specific/linux/wlgreet/default.nix
+++ b/pkgs/os-specific/linux/wlgreet/default.nix
@@ -4,8 +4,8 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  pname = "wlgreet-unstable";
-  version = "2022-01-25";
+  pname = "wlgreet";
+  version = "unstable-2022-01-25";
 
   src = fetchFromSourcehut {
     owner = "~kennylevinsen";
diff --git a/pkgs/servers/monitoring/prometheus/mikrotik-exporter.nix b/pkgs/servers/monitoring/prometheus/mikrotik-exporter.nix
index 6f9e78799a03..9f7147cc00c8 100644
--- a/pkgs/servers/monitoring/prometheus/mikrotik-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/mikrotik-exporter.nix
@@ -1,8 +1,8 @@
 { lib, buildGoModule, fetchFromGitHub, nixosTests }:
 
 buildGoModule rec {
-  pname = "mikrotik-exporter-unstable";
-  version = "2021-08-10";
+  pname = "mikrotik-exporter";
+  version = "unstable-2021-08-10";
 
   src = fetchFromGitHub {
     owner = "nshttpd";
diff --git a/pkgs/servers/shairplay/default.nix b/pkgs/servers/shairplay/default.nix
index 90db957d3c01..15ffcb4eac80 100644
--- a/pkgs/servers/shairplay/default.nix
+++ b/pkgs/servers/shairplay/default.nix
@@ -2,8 +2,8 @@
 , avahi, libao }:
 
 stdenv.mkDerivation rec {
-  pname = "shairplay-unstable";
-  version = "2018-08-24";
+  pname = "shairplay";
+  version = "unstable-2018-08-24";
 
   src = fetchFromGitHub {
     owner  = "juhovh";
diff --git a/pkgs/servers/sql/postgresql/ext/smlar.nix b/pkgs/servers/sql/postgresql/ext/smlar.nix
index e4196b61290c..1f6464fd8b37 100644
--- a/pkgs/servers/sql/postgresql/ext/smlar.nix
+++ b/pkgs/servers/sql/postgresql/ext/smlar.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchgit, postgresql }:
 
 stdenv.mkDerivation rec {
-  pname = "smlar-unstable";
-  version = "2020-10-07";
+  pname = "smlar";
+  version = "unstable-2020-10-07";
 
   src = fetchgit {
     url = "git://sigaev.ru/smlar.git";
diff --git a/pkgs/shells/dgsh/default.nix b/pkgs/shells/dgsh/default.nix
index 2c98938b46d7..83f4fb6c4f7a 100644
--- a/pkgs/shells/dgsh/default.nix
+++ b/pkgs/shells/dgsh/default.nix
@@ -4,8 +4,8 @@
 }:
 
 stdenv.mkDerivation {
-  pname = "dgsh-unstable";
-  version = "2017-02-05";
+  pname = "dgsh";
+  version = "unstable-2017-02-05";
 
   src = fetchFromGitHub {
     owner = "dspinellis";
diff --git a/pkgs/shells/mrsh/default.nix b/pkgs/shells/mrsh/default.nix
index 2b9bc4e3e22e..bd0e22c13982 100644
--- a/pkgs/shells/mrsh/default.nix
+++ b/pkgs/shells/mrsh/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, readline }:
 
 stdenv.mkDerivation rec {
-  pname = "mrsh-unstable";
-  version = "2021-01-10";
+  pname = "mrsh";
+  version = "unstable-2021-01-10";
 
   src = fetchFromGitHub {
     owner = "emersion";
diff --git a/pkgs/shells/zsh/fzf-zsh/default.nix b/pkgs/shells/zsh/fzf-zsh/default.nix
index aa5af013e43e..1503aaaaa71c 100644
--- a/pkgs/shells/zsh/fzf-zsh/default.nix
+++ b/pkgs/shells/zsh/fzf-zsh/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, fzf }:
 
 stdenv.mkDerivation rec {
-  pname = "fzf-zsh-unstable";
-  version = "2019-09-09";
+  pname = "fzf-zsh";
+  version = "unstable-2019-09-09";
 
   src = fetchFromGitHub {
     owner = "Wyntau";
diff --git a/pkgs/shells/zsh/lambda-mod-zsh-theme/default.nix b/pkgs/shells/zsh/lambda-mod-zsh-theme/default.nix
index eae5f77904b5..c33bb6903b0f 100644
--- a/pkgs/shells/zsh/lambda-mod-zsh-theme/default.nix
+++ b/pkgs/shells/zsh/lambda-mod-zsh-theme/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation {
-  pname = "lambda-mod-zsh-theme-unstable";
-  version = "2020-10-03";
+  pname = "lambda-mod-zsh-theme";
+  version = "unstable-2020-10-03";
 
   src = fetchFromGitHub {
     owner = "halfo";
diff --git a/pkgs/tools/compression/bzip2/1_1.nix b/pkgs/tools/compression/bzip2/1_1.nix
index ca5670a2e512..942a52270917 100644
--- a/pkgs/tools/compression/bzip2/1_1.nix
+++ b/pkgs/tools/compression/bzip2/1_1.nix
@@ -6,8 +6,8 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "bzip2-unstable";
-  version = "2020-08-11";
+  pname = "bzip2";
+  version = "unstable-2020-08-11";
 
   src = fetchFromGitLab {
     owner = "federicomenaquintero";
diff --git a/pkgs/tools/filesystems/apfs-fuse/default.nix b/pkgs/tools/filesystems/apfs-fuse/default.nix
index b5d08770ed78..00b55ca55617 100644
--- a/pkgs/tools/filesystems/apfs-fuse/default.nix
+++ b/pkgs/tools/filesystems/apfs-fuse/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, fuse3, bzip2, zlib, attr, cmake }:
 
 stdenv.mkDerivation {
-  pname = "apfs-fuse-unstable";
-  version = "2020-09-28";
+  pname = "apfs-fuse";
+  version = "unstable-2020-09-28";
 
   src = fetchFromGitHub {
     owner  = "sgan81";
diff --git a/pkgs/tools/graphics/lepton/default.nix b/pkgs/tools/graphics/lepton/default.nix
index eb3135032218..8432682cd051 100644
--- a/pkgs/tools/graphics/lepton/default.nix
+++ b/pkgs/tools/graphics/lepton/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, cmake, git, glibc }:
 
 stdenv.mkDerivation rec {
-  version = "2019-08-20";
-  pname = "lepton-unstable";
+  version = "unstable-2019-08-20";
+  pname = "lepton";
 
   src = fetchFromGitHub {
     repo = "lepton";
diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
index f20e2899f185..92788fae2898 100644
--- a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
+++ b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
@@ -30,8 +30,8 @@ let
 in
 
 stdenv.mkDerivation {
-  pname = "skk-dicts-unstable";
-  version = "2020-03-24";
+  pname = "skk-dicts";
+  version = "unstable-2020-03-24";
   srcs = [ small medium large edict assoc ];
   nativeBuildInputs = [ skktools ] ++ lib.optional stdenv.isDarwin libiconv;
 
diff --git a/pkgs/tools/misc/capture/default.nix b/pkgs/tools/misc/capture/default.nix
index d8b2fe676518..1c9fb621f69e 100644
--- a/pkgs/tools/misc/capture/default.nix
+++ b/pkgs/tools/misc/capture/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, slop, ffmpeg, fetchFromGitHub, makeWrapper}:
 
 stdenv.mkDerivation {
-  pname = "capture-unstable";
-  version = "2019-03-10";
+  pname = "capture";
+  version = "unstable-2019-03-10";
 
   src = fetchFromGitHub {
     owner = "buhman";
diff --git a/pkgs/tools/misc/dvtm/unstable.nix b/pkgs/tools/misc/dvtm/unstable.nix
index 65e62be07497..aadf4cf0aa3f 100644
--- a/pkgs/tools/misc/dvtm/unstable.nix
+++ b/pkgs/tools/misc/dvtm/unstable.nix
@@ -1,7 +1,7 @@
 {callPackage, fetchFromGitHub, fetchpatch}:
 callPackage ./dvtm.nix {
-  pname = "dvtm-unstable";
-  version = "2018-03-31";
+  pname = "dvtm";
+  version = "unstable-2018-03-31";
 
   src = fetchFromGitHub {
     owner = "martanne";
diff --git a/pkgs/tools/misc/pb_cli/default.nix b/pkgs/tools/misc/pb_cli/default.nix
index 48b819d5bfdd..e255fc0283a4 100644
--- a/pkgs/tools/misc/pb_cli/default.nix
+++ b/pkgs/tools/misc/pb_cli/default.nix
@@ -6,8 +6,8 @@ assert video -> capture != null;
 assert clipboard -> xclip != null;
 
 stdenv.mkDerivation rec {
-  pname = "pb_cli-unstable";
-  version = "2019-03-10";
+  pname = "pb_cli";
+  version = "unstable-2019-03-10";
 
   src = fetchFromGitHub {
     owner = "ptpb";
diff --git a/pkgs/tools/misc/sd-mux-ctrl/default.nix b/pkgs/tools/misc/sd-mux-ctrl/default.nix
index d42909a5c777..54ec1156ae4a 100644
--- a/pkgs/tools/misc/sd-mux-ctrl/default.nix
+++ b/pkgs/tools/misc/sd-mux-ctrl/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchgit, cmake, pkg-config, libftdi1, popt}:
 
 stdenv.mkDerivation rec {
-  pname = "sd-mux-ctrl-unstable";
-  version = "2020-02-17";
+  pname = "sd-mux-ctrl";
+  version = "unstable-2020-02-17";
 
   src = fetchgit {
     url = "https://git.tizen.org/cgit/tools/testlab/sd-mux";
diff --git a/pkgs/tools/misc/sonota/default.nix b/pkgs/tools/misc/sonota/default.nix
index d111e0b2b717..505b9d9ce556 100644
--- a/pkgs/tools/misc/sonota/default.nix
+++ b/pkgs/tools/misc/sonota/default.nix
@@ -12,8 +12,8 @@ let
   };
 
 in buildPythonApplication rec {
-  pname = "sonota-unstable";
-  version = "2018-10-07";
+  pname = "sonota";
+  version = "unstable-2018-10-07";
 
   src = fetchFromGitHub {
     owner  = "mirko";
diff --git a/pkgs/tools/misc/tewisay/default.nix b/pkgs/tools/misc/tewisay/default.nix
index 3ff7259b9e0a..4ec1f2d236d4 100644
--- a/pkgs/tools/misc/tewisay/default.nix
+++ b/pkgs/tools/misc/tewisay/default.nix
@@ -1,8 +1,8 @@
 { lib, buildGoPackage, fetchFromGitHub, makeWrapper }:
 
 buildGoPackage rec {
-  pname = "tewisay-unstable";
-  version = "2017-04-14";
+  pname = "tewisay";
+  version = "unstable-2017-04-14";
 
   goPackagePath = "github.com/lucy/tewisay";
 
diff --git a/pkgs/tools/misc/xprite-editor/default.nix b/pkgs/tools/misc/xprite-editor/default.nix
index fadeec41031b..4eca8e8e87f3 100644
--- a/pkgs/tools/misc/xprite-editor/default.nix
+++ b/pkgs/tools/misc/xprite-editor/default.nix
@@ -8,8 +8,8 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  pname = "xprite-editor-unstable";
-  version = "2019-09-22";
+  pname = "xprite-editor";
+  version = "unstable-2019-09-22";
 
   src = fetchFromGitHub {
     owner = "rickyhan";
diff --git a/pkgs/tools/misc/xsel/default.nix b/pkgs/tools/misc/xsel/default.nix
index 69061eb15b8b..2a1cfc3a4bf3 100644
--- a/pkgs/tools/misc/xsel/default.nix
+++ b/pkgs/tools/misc/xsel/default.nix
@@ -1,8 +1,8 @@
 { stdenv, lib, fetchFromGitHub, libX11, autoreconfHook }:
 
 stdenv.mkDerivation {
-  pname = "xsel-unstable";
-  version = "2020-05-27";
+  pname = "xsel";
+  version = "unstable-2020-05-27";
 
   src = fetchFromGitHub {
     owner = "kfish";
diff --git a/pkgs/tools/security/medusa/default.nix b/pkgs/tools/security/medusa/default.nix
index 7c2174c52332..0e805481aa1d 100644
--- a/pkgs/tools/security/medusa/default.nix
+++ b/pkgs/tools/security/medusa/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch, pkg-config, freerdp, openssl, libssh2 }:
 
 stdenv.mkDerivation rec {
-  pname = "medusa-unstable";
-  version = "2018-12-16";
+  pname = "medusa";
+  version = "unstable-2018-12-16";
 
   src = fetchFromGitHub {
     owner = "jmk-foofus";
diff --git a/pkgs/tools/system/systemd-journal2gelf/default.nix b/pkgs/tools/system/systemd-journal2gelf/default.nix
index 62a7c9d8aeae..38d6d3318a0c 100644
--- a/pkgs/tools/system/systemd-journal2gelf/default.nix
+++ b/pkgs/tools/system/systemd-journal2gelf/default.nix
@@ -1,8 +1,8 @@
 { lib, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  pname = "SystemdJournal2Gelf-unstable";
-  version = "20200813";
+  pname = "SystemdJournal2Gelf";
+  version = "unstable-20200813";
 
   src = fetchFromGitHub {
     rev = "d389dc8583b752cbd37c389a55a6c82200e47394";
diff --git a/pkgs/tools/wayland/wshowkeys/default.nix b/pkgs/tools/wayland/wshowkeys/default.nix
index 3ce14b543879..f3aaa5918fa5 100644
--- a/pkgs/tools/wayland/wshowkeys/default.nix
+++ b/pkgs/tools/wayland/wshowkeys/default.nix
@@ -4,8 +4,8 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "wshowkeys-unstable";
-  version = "2021-08-01";
+  pname = "wshowkeys";
+  version = "unstable-2021-08-01";
 
   src = fetchFromGitHub {
     owner = "ammgws";
