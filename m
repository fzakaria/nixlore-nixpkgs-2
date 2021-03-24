From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use stdenvNoCC when not building
Date: Wed, 24 Mar 2021 09:29:32 +0000
Message-ID: <117451.patch.0794d5ea9fa0@nixpkgs.nixlore.dev>
In-Reply-To: <117451@nixpkgs.nixlore.dev>
References: <117451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117451/commits/0794d5ea9fa0fc2799feef969d303d02b63f4040
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix               |  2 +-
 nixos/modules/services/misc/gitlab.nix        |  4 +--
 pkgs/applications/audio/clerk/default.nix     |  4 +--
 pkgs/applications/audio/ocenaudio/default.nix |  4 +--
 .../real_time_config_quick_scan/default.nix   |  4 +--
 pkgs/applications/audio/redoflacs/default.nix |  4 +--
 .../applications/audio/split2flac/default.nix |  4 +--
 .../blockchains/exodus/default.nix            |  4 +--
 pkgs/applications/graphics/drawio/default.nix |  4 +--
 pkgs/applications/graphics/yed/default.nix    |  4 +--
 pkgs/applications/misc/koreader/default.nix   |  4 +--
 pkgs/applications/misc/pell/default.nix       |  4 +--
 pkgs/applications/misc/xmind/default.nix      |  8 +++---
 .../science/biology/macse/default.nix         |  4 +--
 .../git-and-tools/diff-so-fancy/default.nix   |  4 +--
 .../git-and-tools/git-extras/default.nix      |  4 +--
 .../git-and-tools/git-my/default.nix          |  4 +--
 .../git-and-tools/git-radar/default.nix       |  4 +--
 .../git-and-tools/git-reparent/default.nix    |  4 +--
 .../git-and-tools/git-secrets/default.nix     |  4 +--
 .../git-and-tools/git-standup/default.nix     |  4 +--
 .../git-and-tools/git-sync/default.nix        |  4 +--
 .../git-and-tools/git-test/default.nix        |  4 +--
 .../git-and-tools/svn2git/default.nix         |  6 ++--
 .../version-management/gitolite/default.nix   |  4 +--
 .../version-management/yadm/default.nix       |  4 +--
 pkgs/applications/video/freetube/default.nix  |  4 +--
 .../video/streamlink-twitch-gui/bin.nix       |  6 ++--
 .../window-managers/i3/layout-manager.nix     |  4 +--
 .../window-managers/sway/contrib.nix          |  4 +--
 .../alternatives/blas/default.nix             | 28 +++++++++----------
 .../alternatives/lapack/default.nix           | 20 ++++++-------
 .../documentation/mustache-spec/default.nix   |  4 +--
 .../documentation/scheme-manpages/default.nix |  4 +--
 pkgs/data/fonts/profont/default.nix           |  4 +--
 .../data/fonts/twemoji-color-font/default.nix |  4 +--
 pkgs/data/misc/wireless-regdb/default.nix     |  4 +--
 .../stylesheets/xslt/docbook-xsl/default.nix  |  4 +--
 pkgs/data/themes/albatross/default.nix        |  4 +--
 pkgs/data/themes/cdetheme/default.nix         |  4 +--
 .../data/themes/clearlooks-phenix/default.nix |  4 +--
 pkgs/data/themes/equilux-theme/default.nix    |  4 +--
 pkgs/data/themes/marwaita-manjaro/default.nix |  4 +--
 .../themes/marwaita-peppermint/default.nix    |  4 +--
 pkgs/data/themes/marwaita-pop_os/default.nix  |  4 +--
 pkgs/data/themes/marwaita-ubuntu/default.nix  |  4 +--
 pkgs/data/themes/marwaita/default.nix         |  4 +--
 pkgs/data/themes/materia-theme/default.nix    |  4 +--
 pkgs/data/themes/numix-sx/default.nix         |  4 +--
 pkgs/data/themes/skeu/default.nix             |  4 +--
 pkgs/data/themes/venta/default.nix            |  4 +--
 .../gnome/extensions/paperwm/default.nix      |  4 +--
 .../pidgin-im-integration/default.nix         |  4 +--
 .../sound-output-device-chooser/default.nix   |  4 +--
 .../window-corner-preview/default.nix         |  4 +--
 .../pantheon/apps/switchboard/wrapper.nix     |  4 +--
 pkgs/games/dxx-rebirth/assets.nix             |  4 +--
 pkgs/games/factorio/default.nix               |  6 ++--
 pkgs/games/scummvm/games.nix                  |  4 +--
 pkgs/games/steam/steamcmd.nix                 |  4 +--
 pkgs/servers/grocy/default.nix                |  4 +--
 pkgs/servers/http/jetty/default.nix           |  4 +--
 pkgs/servers/jicofo/default.nix               |  4 +--
 pkgs/servers/jitsi-videobridge/default.nix    |  4 +--
 pkgs/servers/monitoring/icinga2/default.nix   |  2 +-
 pkgs/servers/monitoring/longview/default.nix  |  4 +--
 pkgs/servers/monitoring/plugins/wmic-bin.nix  |  4 +--
 .../monitoring/plugins/wmiplus/default.nix    |  4 +--
 .../monitoring/prometheus/knot-exporter.nix   |  4 +--
 pkgs/servers/pulseaudio/hsphfpd.nix           |  4 +--
 pkgs/servers/roundcube/default.nix            |  4 +--
 pkgs/servers/sickbeard/sickgear.nix           |  4 +--
 pkgs/servers/tt-rss/theme-feedly/default.nix  |  4 +--
 .../discourse/mail_receiver/default.nix       |  4 +--
 pkgs/servers/web-apps/jitsi-meet/default.nix  |  4 +--
 pkgs/servers/web-apps/wallabag/default.nix    |  4 +--
 pkgs/servers/web-apps/wiki-js/default.nix     |  4 +--
 pkgs/shells/zsh/fzf-zsh/default.nix           |  4 +--
 pkgs/shells/zsh/gradle-completion/default.nix |  4 +--
 pkgs/shells/zsh/zplug/default.nix             |  4 +--
 pkgs/shells/zsh/zsh-bd/default.nix            |  4 +--
 .../shells/zsh/zsh-you-should-use/default.nix |  4 +--
 pkgs/tools/text/epubcheck/default.nix         |  4 +--
 pkgs/tools/text/gpt2tc/default.nix            |  6 ++--
 pkgs/tools/text/jsawk/default.nix             |  4 +--
 pkgs/tools/text/txt2tags/default.nix          |  4 +--
 pkgs/tools/text/xml/basex/default.nix         |  8 +++---
 87 files changed, 199 insertions(+), 201 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 8dd7101947fa..6b498e1627dd 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -241,7 +241,7 @@ in
       {
         etc."fish/generated_completions".source =
         let
-          patchedGenerator = pkgs.stdenv.mkDerivation {
+          patchedGenerator = pkgs.stdenvNoCC.mkDerivation {
             name = "fish_patched-completion-generator";
             srcs = [
               "${pkgs.fish}/share/fish/tools/create_manpage_completions.py"
diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 219155777db9..03271616de39 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -168,7 +168,7 @@ let
     MALLOC_ARENA_MAX = "2";
   } // cfg.extraEnv;
 
-  gitlab-rake = pkgs.stdenv.mkDerivation {
+  gitlab-rake = pkgs.stdenvNoCC.mkDerivation {
     name = "gitlab-rake";
     buildInputs = [ pkgs.makeWrapper ];
     dontBuild = true;
@@ -183,7 +183,7 @@ let
      '';
   };
 
-  gitlab-rails = pkgs.stdenv.mkDerivation {
+  gitlab-rails = pkgs.stdenvNoCC.mkDerivation {
     name = "gitlab-rails";
     buildInputs = [ pkgs.makeWrapper ];
     dontBuild = true;
diff --git a/pkgs/applications/audio/clerk/default.nix b/pkgs/applications/audio/clerk/default.nix
index ff9dca961aea..3e70fc3ddb26 100644
--- a/pkgs/applications/audio/clerk/default.nix
+++ b/pkgs/applications/audio/clerk/default.nix
@@ -1,5 +1,5 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitHub
 , makeWrapper
 , rofi
@@ -10,7 +10,7 @@
 , libnotify
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "clerk";
   version = "unstable-2016-10-14";
 
diff --git a/pkgs/applications/audio/ocenaudio/default.nix b/pkgs/applications/audio/ocenaudio/default.nix
index 30011b2be3ea..74a925b25e4b 100644
--- a/pkgs/applications/audio/ocenaudio/default.nix
+++ b/pkgs/applications/audio/ocenaudio/default.nix
@@ -1,4 +1,4 @@
-{ stdenv
+{ stdenvNoCC
 , lib
 , fetchurl
 , autoPatchelfHook
@@ -9,7 +9,7 @@
 , bzip2
 , libpulseaudio }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "ocenaudio";
   version = "3.11.2";
 
diff --git a/pkgs/applications/audio/real_time_config_quick_scan/default.nix b/pkgs/applications/audio/real_time_config_quick_scan/default.nix
index 8bc2553f521b..320f2c1af0b9 100644
--- a/pkgs/applications/audio/real_time_config_quick_scan/default.nix
+++ b/pkgs/applications/audio/real_time_config_quick_scan/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, perlPackages, makeWrapper }:
+{ lib, stdenvNoCC, fetchFromGitHub, perlPackages, makeWrapper }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "realTimeConfigQuickScan";
   version = "unstable-2020-07-23";
 
diff --git a/pkgs/applications/audio/redoflacs/default.nix b/pkgs/applications/audio/redoflacs/default.nix
index 999dc90a6e4e..770361eb8083 100644
--- a/pkgs/applications/audio/redoflacs/default.nix
+++ b/pkgs/applications/audio/redoflacs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv
+{ stdenvNoCC
 , lib
 , fetchFromGitHub
 , makeWrapper
@@ -7,7 +7,7 @@
 , sox
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "redoflacs";
   version = "0.30.20190903";
 
diff --git a/pkgs/applications/audio/split2flac/default.nix b/pkgs/applications/audio/split2flac/default.nix
index 92f0753fd783..fcc157da46bd 100644
--- a/pkgs/applications/audio/split2flac/default.nix
+++ b/pkgs/applications/audio/split2flac/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper
+{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper
 , shntool, cuetools
 , flac, faac, mp4v2, wavpack, mac
 , imagemagick, libiconv, enca, lame, pythonPackages, vorbis-tools
@@ -17,7 +17,7 @@ let
       ]}
   '';
 
-in stdenv.mkDerivation rec {
+in stdenvNoCC.mkDerivation rec {
   pname = "split2flac";
   version = "122";
 
diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
index 39d13189e8e6..e98151e6ff58 100644
--- a/pkgs/applications/blockchains/exodus/default.nix
+++ b/pkgs/applications/blockchains/exodus/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, lib, fetchurl, unzip, glib, systemd, nss, nspr, gtk3-x11, pango,
+{ stdenvNoCC, lib, fetchurl, unzip, glib, systemd, nss, nspr, gtk3-x11, pango,
 atk, cairo, gdk-pixbuf, xorg, xorg_sys_opengl, util-linux, alsa-lib, dbus, at-spi2-atk,
 cups, vivaldi-ffmpeg-codecs, libpulseaudio, at-spi2-core, libxkbcommon, mesa }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "exodus";
   version = "21.10.25";
 
diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
index e229302bf553..ca2b201229f5 100644
--- a/pkgs/applications/graphics/drawio/default.nix
+++ b/pkgs/applications/graphics/drawio/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, rpmextract, autoPatchelfHook, wrapGAppsHook
+{ stdenvNoCC, lib, fetchurl, rpmextract, autoPatchelfHook, wrapGAppsHook
 
 # Dynamic libraries
 , alsa-lib, atk, at-spi2-atk, at-spi2-core, cairo, dbus, cups, expat
@@ -9,7 +9,7 @@
 , systemd
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "drawio";
   version = "16.1.2";
 
diff --git a/pkgs/applications/graphics/yed/default.nix b/pkgs/applications/graphics/yed/default.nix
index d2873f641428..b44d1f7db5f8 100644
--- a/pkgs/applications/graphics/yed/default.nix
+++ b/pkgs/applications/graphics/yed/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchzip, makeWrapper, unzip, jre, wrapGAppsHook }:
+{ lib, stdenvNoCC, fetchzip, makeWrapper, unzip, jre, wrapGAppsHook }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "yEd";
   version = "3.21.1";
 
diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 74319262d5ce..09bd0b660356 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv
+{ lib, stdenvNoCC
 , fetchurl
 , makeWrapper
 , dpkg
@@ -11,7 +11,7 @@
 , noto-fonts
 , nerdfonts }:
 let font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
-in stdenv.mkDerivation rec {
+in stdenvNoCC.mkDerivation rec {
   pname = "koreader";
   version = "2021.12.1";
 
diff --git a/pkgs/applications/misc/pell/default.nix b/pkgs/applications/misc/pell/default.nix
index 0b21de1e91e0..fb5e044acf5d 100644
--- a/pkgs/applications/misc/pell/default.nix
+++ b/pkgs/applications/misc/pell/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, scsh, sox, libnotify }:
+{ lib, stdenvNoCC, fetchFromGitHub, scsh, sox, libnotify }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "pell";
   version = "0.0.4";
 
diff --git a/pkgs/applications/misc/xmind/default.nix b/pkgs/applications/misc/xmind/default.nix
index 5f71f9099266..42edf79c658f 100644
--- a/pkgs/applications/misc/xmind/default.nix
+++ b/pkgs/applications/misc/xmind/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, lib, fetchzip, fetchurl, gtk2, jre, libXtst, makeWrapper, makeDesktopItem, runtimeShell }:
+{ stdenvNoCC, lib, fetchzip, fetchurl, gtk2, jre, libXtst, makeWrapper, makeDesktopItem, runtimeShell }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "xmind";
   version = "8-update8";
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = let
-    targetDir = if stdenv.hostPlatform.system == "i686-linux"
+    targetDir = if stdenvNoCC.hostPlatform.system == "i686-linux"
       then "XMind_i386"
       else "XMind_amd64";
   in ''
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     cp "${desktopItem}/share/applications/XMind.desktop" $out/share/applications/XMind.desktop
     cp ${srcIcon} $out/share/icons/hicolor/scalable/apps/xmind.png
 
-    patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
+    patchelf --set-interpreter $(cat ${stdenvNoCC.cc}/nix-support/dynamic-linker) \
       $out/libexec/XMind
 
     wrapProgram $out/libexec/XMind \
diff --git a/pkgs/applications/science/biology/macse/default.nix b/pkgs/applications/science/biology/macse/default.nix
index 66f4a1671d1c..a876a9597463 100644
--- a/pkgs/applications/science/biology/macse/default.nix
+++ b/pkgs/applications/science/biology/macse/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, jre, makeWrapper }:
+{ lib, stdenvNoCC, fetchurl, jre, makeWrapper }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "macse";
   version = "2.03";
 
diff --git a/pkgs/applications/version-management/git-and-tools/diff-so-fancy/default.nix b/pkgs/applications/version-management/git-and-tools/diff-so-fancy/default.nix
index 0d346e3598d4..d6a7fddf9836 100644
--- a/pkgs/applications/version-management/git-and-tools/diff-so-fancy/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/diff-so-fancy/default.nix
@@ -1,6 +1,6 @@
-{lib, stdenv, git, perl, ncurses, coreutils, fetchFromGitHub, makeWrapper, ...}:
+{lib, stdenvNoCC, git, perl, ncurses, coreutils, fetchFromGitHub, makeWrapper }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "diff-so-fancy";
   version = "1.4.3";
 
diff --git a/pkgs/applications/version-management/git-and-tools/git-extras/default.nix b/pkgs/applications/version-management/git-and-tools/git-extras/default.nix
index 2037122bf277..1844831a1222 100644
--- a/pkgs/applications/version-management/git-and-tools/git-extras/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-extras/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, unixtools, which }:
+{ lib, stdenvNoCC, fetchFromGitHub, unixtools, which }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "git-extras";
   version = "6.3.0";
 
diff --git a/pkgs/applications/version-management/git-and-tools/git-my/default.nix b/pkgs/applications/version-management/git-and-tools/git-my/default.nix
index d8ce7a42bb59..27d1a3dba75c 100644
--- a/pkgs/applications/version-management/git-and-tools/git-my/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-my/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenvNoCC, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "git-my";
   version = "1.1.2";
 
diff --git a/pkgs/applications/version-management/git-and-tools/git-radar/default.nix b/pkgs/applications/version-management/git-and-tools/git-radar/default.nix
index 1cd14aa96927..beef6088f744 100644
--- a/pkgs/applications/version-management/git-and-tools/git-radar/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-radar/default.nix
@@ -1,6 +1,6 @@
-{lib, stdenv, fetchFromGitHub}:
+{lib, stdenvNoCC, fetchFromGitHub}:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "git-radar";
   version = "0.6";
 
diff --git a/pkgs/applications/version-management/git-and-tools/git-reparent/default.nix b/pkgs/applications/version-management/git-and-tools/git-reparent/default.nix
index ec1c44b96134..4c2b063ab705 100644
--- a/pkgs/applications/version-management/git-and-tools/git-reparent/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-reparent/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, git, gnused }:
+{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, git, gnused }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "git-reparent";
   version = "unstable-2017-09-03";
 
diff --git a/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix b/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix
index 154a4048e0a7..e4af0d8c6b65 100644
--- a/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, git, coreutils }:
+{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, git, coreutils }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "git-secrets";
   version = "1.3.0";
 
diff --git a/pkgs/applications/version-management/git-and-tools/git-standup/default.nix b/pkgs/applications/version-management/git-and-tools/git-standup/default.nix
index 2bbf7840138d..a554203d926f 100644
--- a/pkgs/applications/version-management/git-and-tools/git-standup/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-standup/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, git }:
+{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, git }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "git-standup";
   version = "2.3.2";
 
diff --git a/pkgs/applications/version-management/git-and-tools/git-sync/default.nix b/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
index 14696903542b..15dbe6c25849 100644
--- a/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, coreutils, git, gnugrep, gnused, makeWrapper, inotify-tools }:
+{ lib, stdenvNoCC, fetchFromGitHub, coreutils, git, gnugrep, gnused, makeWrapper, inotify-tools }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "git-sync";
   version = "unstable-2021-07-14";
 
diff --git a/pkgs/applications/version-management/git-and-tools/git-test/default.nix b/pkgs/applications/version-management/git-and-tools/git-test/default.nix
index 624ce5616909..a475b1818c69 100644
--- a/pkgs/applications/version-management/git-and-tools/git-test/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-test/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, git }:
+{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, git }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "git-test";
   version = "1.0.4";
 
diff --git a/pkgs/applications/version-management/git-and-tools/svn2git/default.nix b/pkgs/applications/version-management/git-and-tools/svn2git/default.nix
index 562658a6e99f..f98ffd25939c 100644
--- a/pkgs/applications/version-management/git-and-tools/svn2git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/svn2git/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, ruby, makeWrapper, git }:
+{ lib, stdenvNoCC, fetchFromGitHub, ruby, makeWrapper, git }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "svn2git";
   version = "2.4.0";
 
@@ -13,8 +13,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ ruby makeWrapper ];
 
-  dontBuild = true;
-
   installPhase = ''
     mkdir -p $out
     cp -r lib $out/
diff --git a/pkgs/applications/version-management/gitolite/default.nix b/pkgs/applications/version-management/gitolite/default.nix
index e9712a859d74..89aef79cbbdb 100644
--- a/pkgs/applications/version-management/gitolite/default.nix
+++ b/pkgs/applications/version-management/gitolite/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchFromGitHub, git, lib, makeWrapper, nettools, perl, perlPackages }:
+{ stdenvNoCC, fetchFromGitHub, git, lib, makeWrapper, nettools, perl, perlPackages }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "gitolite";
   version = "3.6.12";
 
diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
index e0e26b804f58..629515af278c 100644
--- a/pkgs/applications/version-management/yadm/default.nix
+++ b/pkgs/applications/version-management/yadm/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, git, gnupg, installShellFiles }:
+{ lib, stdenvNoCC, fetchFromGitHub, git, gnupg, installShellFiles }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "yadm";
   version = "3.1.1";
 
diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
index c5a2a3138609..3a66f4b61abe 100644
--- a/pkgs/applications/video/freetube/default.nix
+++ b/pkgs/applications/video/freetube/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron }:
+{ stdenvNoCC, lib, fetchurl, appimageTools, makeWrapper, electron }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "freetube";
   version = "0.15.1";
 
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index 53e87fbb2b9d..927339e812f5 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -3,7 +3,7 @@
 , lib
 , makeDesktopItem
 , makeWrapper
-, stdenv
+, stdenvNoCC
 , wrapGAppsHook
 , at-spi2-core
 , atk
@@ -30,14 +30,14 @@ let
   runtimeLibs = lib.makeLibraryPath [ libudev0-shim ];
   runtimeBins = lib.makeBinPath [ streamlink ];
   arch =
-    if stdenv.hostPlatform.system == "x86_64-linux"
+    if stdenvNoCC.hostPlatform.system == "x86_64-linux"
     then
       "linux64"
     else
       "linux32";
 
 in
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "${basename}-bin";
   version = "1.11.0";
 
diff --git a/pkgs/applications/window-managers/i3/layout-manager.nix b/pkgs/applications/window-managers/i3/layout-manager.nix
index 8fd0364bb58c..391336c1c922 100644
--- a/pkgs/applications/window-managers/i3/layout-manager.nix
+++ b/pkgs/applications/window-managers/i3/layout-manager.nix
@@ -1,10 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, vim, makeWrapper, jq, rofi, xrandr, xdotool, i3, gawk, libnotify }:
+{ lib, stdenvNoCC, fetchFromGitHub, vim, makeWrapper, jq, rofi, xrandr, xdotool, i3, gawk, libnotify }:
 
 let
   path = lib.makeBinPath [ vim jq rofi xrandr xdotool i3 gawk libnotify ];
 in
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "i3-layout-manager";
   version = "unstable-2020-05-04";
 
diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
index caf34e543b7b..2d710bcfb8a0 100644
--- a/pkgs/applications/window-managers/sway/contrib.nix
+++ b/pkgs/applications/window-managers/sway/contrib.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv
+{ lib, stdenvNoCC
 
 , fetchurl
 , coreutils
@@ -16,7 +16,7 @@
 
 {
 
-grimshot = stdenv.mkDerivation rec {
+grimshot = stdenvNoCC.mkDerivation rec {
   pname = "grimshot";
   version = sway-unwrapped.version;
 
diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
index 8917784bc6c3..dad7be07f169 100644
--- a/pkgs/build-support/alternatives/blas/default.nix
+++ b/pkgs/build-support/alternatives/blas/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv
+{ lib, stdenvNoCC
 , lapack-reference, openblasCompat, openblas
 , isILP64 ? false
 , blasProvider ? if isILP64 then openblas else openblasCompat }:
@@ -26,9 +26,9 @@ let
   ];
 
   version = "3";
-  canonicalExtension = if stdenv.hostPlatform.isLinux
-                       then "${stdenv.hostPlatform.extensions.sharedLibrary}.${version}"
-                       else stdenv.hostPlatform.extensions.sharedLibrary;
+  canonicalExtension = if stdenvNoCC.hostPlatform.isLinux
+                       then "${stdenvNoCC.hostPlatform.extensions.sharedLibrary}.${version}"
+                       else stdenvNoCC.hostPlatform.extensions.sharedLibrary;
 
 
   blasImplementation = lib.getName blasProvider;
@@ -37,7 +37,7 @@ in
 
 assert isILP64 -> (blasImplementation == "openblas" && blasProvider.blas64) || blasImplementation == "mkl";
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "blas";
   inherit version;
 
@@ -77,18 +77,18 @@ stdenv.mkDerivation {
   cp -L "$libblas" $out/lib/libblas${canonicalExtension}
   chmod +w $out/lib/libblas${canonicalExtension}
 
-'' + (if stdenv.hostPlatform.parsed.kernel.execFormat.name == "elf" then ''
+'' + (if stdenvNoCC.hostPlatform.parsed.kernel.execFormat.name == "elf" then ''
   patchelf --set-soname libblas${canonicalExtension} $out/lib/libblas${canonicalExtension}
   patchelf --set-rpath "$(patchelf --print-rpath $out/lib/libblas${canonicalExtension}):${lib.getLib blasProvider}/lib" $out/lib/libblas${canonicalExtension}
-'' else if stdenv.hostPlatform.isDarwin then ''
+'' else if stdenvNoCC.hostPlatform.isDarwin then ''
   install_name_tool \
     -id $out/lib/libblas${canonicalExtension} \
     -add_rpath ${lib.getLib blasProvider}/lib \
     $out/lib/libblas${canonicalExtension}
 '' else "") + ''
 
-  if [ "$out/lib/libblas${canonicalExtension}" != "$out/lib/libblas${stdenv.hostPlatform.extensions.sharedLibrary}" ]; then
-    ln -s $out/lib/libblas${canonicalExtension} "$out/lib/libblas${stdenv.hostPlatform.extensions.sharedLibrary}"
+  if [ "$out/lib/libblas${canonicalExtension}" != "$out/lib/libblas${stdenvNoCC.hostPlatform.extensions.sharedLibrary}" ]; then
+    ln -s $out/lib/libblas${canonicalExtension} "$out/lib/libblas${stdenvNoCC.hostPlatform.extensions.sharedLibrary}"
   fi
 
   cat <<EOF > $dev/lib/pkgconfig/blas.pc
@@ -109,17 +109,17 @@ EOF
   cp -L "$libcblas" $out/lib/libcblas${canonicalExtension}
   chmod +w $out/lib/libcblas${canonicalExtension}
 
-'' + (if stdenv.hostPlatform.parsed.kernel.execFormat.name == "elf" then ''
+'' + (if stdenvNoCC.hostPlatform.parsed.kernel.execFormat.name == "elf" then ''
   patchelf --set-soname libcblas${canonicalExtension} $out/lib/libcblas${canonicalExtension}
   patchelf --set-rpath "$(patchelf --print-rpath $out/lib/libcblas${canonicalExtension}):${lib.getLib blasProvider}/lib" $out/lib/libcblas${canonicalExtension}
-'' else if stdenv.hostPlatform.isDarwin then ''
+'' else if stdenvNoCC.hostPlatform.isDarwin then ''
   install_name_tool \
     -id $out/lib/libcblas${canonicalExtension} \
     -add_rpath ${lib.getLib blasProvider}/lib \
     $out/lib/libcblas${canonicalExtension}
 '' else "") + ''
-  if [ "$out/lib/libcblas${canonicalExtension}" != "$out/lib/libcblas${stdenv.hostPlatform.extensions.sharedLibrary}" ]; then
-    ln -s $out/lib/libcblas${canonicalExtension} "$out/lib/libcblas${stdenv.hostPlatform.extensions.sharedLibrary}"
+  if [ "$out/lib/libcblas${canonicalExtension}" != "$out/lib/libcblas${stdenvNoCC.hostPlatform.extensions.sharedLibrary}" ]; then
+    ln -s $out/lib/libcblas${canonicalExtension} "$out/lib/libcblas${stdenvNoCC.hostPlatform.extensions.sharedLibrary}"
   fi
 
   cp ${lib.getDev lapack-reference}/include/cblas{,_mangling}.h $dev/include
@@ -134,7 +134,7 @@ EOF
 '' + lib.optionalString (blasImplementation == "mkl") ''
   mkdir -p $out/nix-support
   echo 'export MKL_INTERFACE_LAYER=${lib.optionalString isILP64 "I"}LP64,GNU' > $out/nix-support/setup-hook
-  ln -s $out/lib/libblas${canonicalExtension} $out/lib/libmkl_rt${stdenv.hostPlatform.extensions.sharedLibrary}
+  ln -s $out/lib/libblas${canonicalExtension} $out/lib/libmkl_rt${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
   ln -sf ${blasProvider}/include/* $dev/include
 '');
 }
diff --git a/pkgs/build-support/alternatives/lapack/default.nix b/pkgs/build-support/alternatives/lapack/default.nix
index 61da183c835d..aa1a588b1c64 100644
--- a/pkgs/build-support/alternatives/lapack/default.nix
+++ b/pkgs/build-support/alternatives/lapack/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv
+{ lib, stdenvNoCC
 , lapack-reference, openblasCompat, openblas
 , isILP64 ? false
 , lapackProvider ? if isILP64 then openblas else openblasCompat }:
@@ -6,9 +6,9 @@
 let
 
   version = "3";
-  canonicalExtension = if stdenv.hostPlatform.isLinux
-                       then "${stdenv.hostPlatform.extensions.sharedLibrary}.${version}"
-                       else stdenv.hostPlatform.extensions.sharedLibrary;
+  canonicalExtension = if stdenvNoCC.hostPlatform.isLinux
+                       then "${stdenvNoCC.hostPlatform.extensions.sharedLibrary}.${version}"
+                       else stdenvNoCC.hostPlatform.extensions.sharedLibrary;
 
   lapackImplementation = lib.getName lapackProvider;
 
@@ -16,7 +16,7 @@ in
 
 assert isILP64 -> (lapackImplementation == "openblas" && lapackProvider.blas64) || lapackImplementation == "mkl";
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "lapack";
   inherit version;
 
@@ -51,13 +51,13 @@ stdenv.mkDerivation {
   cp -L "$liblapack" $out/lib/liblapack${canonicalExtension}
   chmod +w $out/lib/liblapack${canonicalExtension}
 
-'' + (if stdenv.hostPlatform.parsed.kernel.execFormat.name == "elf" then ''
+'' + (if stdenvNoCC.hostPlatform.parsed.kernel.execFormat.name == "elf" then ''
   patchelf --set-soname liblapack${canonicalExtension} $out/lib/liblapack${canonicalExtension}
   patchelf --set-rpath "$(patchelf --print-rpath $out/lib/liblapack${canonicalExtension}):${lapackProvider}/lib" $out/lib/liblapack${canonicalExtension}
 '' else "") + ''
 
-  if [ "$out/lib/liblapack${canonicalExtension}" != "$out/lib/liblapack${stdenv.hostPlatform.extensions.sharedLibrary}" ]; then
-    ln -s $out/lib/liblapack${canonicalExtension} "$out/lib/liblapack${stdenv.hostPlatform.extensions.sharedLibrary}"
+  if [ "$out/lib/liblapack${canonicalExtension}" != "$out/lib/liblapack${stdenvNoCC.hostPlatform.extensions.sharedLibrary}" ]; then
+    ln -s $out/lib/liblapack${canonicalExtension} "$out/lib/liblapack${stdenvNoCC.hostPlatform.extensions.sharedLibrary}"
   fi
 
   install -D ${lib.getDev lapack-reference}/include/lapack.h $dev/include/lapack.h
@@ -80,7 +80,7 @@ EOF
   cp -L "$liblapacke" $out/lib/liblapacke${canonicalExtension}
   chmod +w $out/lib/liblapacke${canonicalExtension}
 
-'' + (if stdenv.hostPlatform.parsed.kernel.execFormat.name == "elf" then ''
+'' + (if stdenvNoCC.hostPlatform.parsed.kernel.execFormat.name == "elf" then ''
   patchelf --set-soname liblapacke${canonicalExtension} $out/lib/liblapacke${canonicalExtension}
   patchelf --set-rpath "$(patchelf --print-rpath $out/lib/liblapacke${canonicalExtension}):${lib.getLib lapackProvider}/lib" $out/lib/liblapacke${canonicalExtension}
 '' else "") + ''
@@ -101,7 +101,7 @@ EOF
 '' + lib.optionalString (lapackImplementation == "mkl") ''
   mkdir -p $out/nix-support
   echo 'export MKL_INTERFACE_LAYER=${lib.optionalString isILP64 "I"}LP64,GNU' > $out/nix-support/setup-hook
-  ln -s $out/lib/liblapack${canonicalExtension} $out/lib/libmkl_rt${stdenv.hostPlatform.extensions.sharedLibrary}
+  ln -s $out/lib/liblapack${canonicalExtension} $out/lib/libmkl_rt${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
   ln -sf ${lapackProvider}/include/* $dev/include
 '');
 }
diff --git a/pkgs/data/documentation/mustache-spec/default.nix b/pkgs/data/documentation/mustache-spec/default.nix
index ce611c192f66..3c3172dbf7f0 100644
--- a/pkgs/data/documentation/mustache-spec/default.nix
+++ b/pkgs/data/documentation/mustache-spec/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, lib, fetchFromGitHub }:
+{ stdenvNoCC, lib, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "mustache-spec";
   version = "1.0.2";
 
diff --git a/pkgs/data/documentation/scheme-manpages/default.nix b/pkgs/data/documentation/scheme-manpages/default.nix
index 900f28edc8d2..83678d7cc0a9 100644
--- a/pkgs/data/documentation/scheme-manpages/default.nix
+++ b/pkgs/data/documentation/scheme-manpages/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenvNoCC, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "scheme-manpages-unstable";
   version = "2021-03-11";
 
diff --git a/pkgs/data/fonts/profont/default.nix b/pkgs/data/fonts/profont/default.nix
index 3570bf7bf91a..480378684856 100644
--- a/pkgs/data/fonts/profont/default.nix
+++ b/pkgs/data/fonts/profont/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchzip, mkfontscale }:
+{ lib, stdenvNoCC, fetchzip, mkfontscale }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "profont";
   version = "2019-11";
 
diff --git a/pkgs/data/fonts/twemoji-color-font/default.nix b/pkgs/data/fonts/twemoji-color-font/default.nix
index ae1d3f9927fb..be245009b965 100644
--- a/pkgs/data/fonts/twemoji-color-font/default.nix
+++ b/pkgs/data/fonts/twemoji-color-font/default.nix
@@ -1,9 +1,9 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchurl
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "twemoji-color-font";
   version = "13.1.0";
 
diff --git a/pkgs/data/misc/wireless-regdb/default.nix b/pkgs/data/misc/wireless-regdb/default.nix
index 2a729c7aa2fc..69fe467b4666 100644
--- a/pkgs/data/misc/wireless-regdb/default.nix
+++ b/pkgs/data/misc/wireless-regdb/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenvNoCC, fetchurl }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "wireless-regdb";
   version = "2021.08.28";
 
diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
index 28737253af5e..c10dc909420e 100644
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
@@ -1,10 +1,10 @@
-{ lib, stdenv, substituteAll, fetchurl, fetchpatch, findXMLCatalogs, writeScriptBin, ruby, bash }:
+{ lib, stdenvNoCC, substituteAll, fetchurl, fetchpatch, findXMLCatalogs, writeScriptBin, ruby, bash }:
 
 let
 
   common = { pname, sha256, suffix ? "" }: let
     legacySuffix = if suffix == "-nons" then "" else "-ns";
-    self = stdenv.mkDerivation rec {
+    self = stdenvNoCC.mkDerivation rec {
       inherit pname;
       version = "1.79.2";
 
diff --git a/pkgs/data/themes/albatross/default.nix b/pkgs/data/themes/albatross/default.nix
index b53dd553ca2d..f3d6431cd117 100644
--- a/pkgs/data/themes/albatross/default.nix
+++ b/pkgs/data/themes/albatross/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenvNoCC, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "Albatross";
   version = "1.7.4";
 
diff --git a/pkgs/data/themes/cdetheme/default.nix b/pkgs/data/themes/cdetheme/default.nix
index a2d6568b9a87..6f10420f54f1 100644
--- a/pkgs/data/themes/cdetheme/default.nix
+++ b/pkgs/data/themes/cdetheme/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, python2Packages }:
+{ lib, stdenvNoCC, fetchFromGitHub, python2Packages }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "cdetheme";
   version = "1.3";
 
diff --git a/pkgs/data/themes/clearlooks-phenix/default.nix b/pkgs/data/themes/clearlooks-phenix/default.nix
index 0157914d8fcc..e2fdabc612b3 100644
--- a/pkgs/data/themes/clearlooks-phenix/default.nix
+++ b/pkgs/data/themes/clearlooks-phenix/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchzip }:
+{ lib, stdenvNoCC, fetchzip }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   version = "7.0.1";
   pname = "clearlooks-phenix";
 
diff --git a/pkgs/data/themes/equilux-theme/default.nix b/pkgs/data/themes/equilux-theme/default.nix
index 067c2b88a099..0c682f6d99b4 100644
--- a/pkgs/data/themes/equilux-theme/default.nix
+++ b/pkgs/data/themes/equilux-theme/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, gnome, glib, libxml2, gtk-engine-murrine, gdk-pixbuf, librsvg, bc }:
+{ lib, stdenvNoCC, fetchFromGitHub, gnome, glib, libxml2, gtk-engine-murrine, gdk-pixbuf, librsvg, bc }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "equilux-theme";
   version = "20181029";
 
diff --git a/pkgs/data/themes/marwaita-manjaro/default.nix b/pkgs/data/themes/marwaita-manjaro/default.nix
index 5cbf4c192085..3cb76069f651 100644
--- a/pkgs/data/themes/marwaita-manjaro/default.nix
+++ b/pkgs/data/themes/marwaita-manjaro/default.nix
@@ -1,5 +1,5 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitHub
 , gdk-pixbuf
 , gtk-engine-murrine
@@ -7,7 +7,7 @@
 , librsvg
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "marwaita-manjaro";
   version = "10.3";
 
diff --git a/pkgs/data/themes/marwaita-peppermint/default.nix b/pkgs/data/themes/marwaita-peppermint/default.nix
index 6873cd31f8dd..755f4662a858 100644
--- a/pkgs/data/themes/marwaita-peppermint/default.nix
+++ b/pkgs/data/themes/marwaita-peppermint/default.nix
@@ -1,5 +1,5 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitHub
 , gdk-pixbuf
 , gtk-engine-murrine
@@ -7,7 +7,7 @@
 , librsvg
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "marwaita-peppermint";
   version = "10.3";
 
diff --git a/pkgs/data/themes/marwaita-pop_os/default.nix b/pkgs/data/themes/marwaita-pop_os/default.nix
index ca35460eff14..5c65f0b26292 100644
--- a/pkgs/data/themes/marwaita-pop_os/default.nix
+++ b/pkgs/data/themes/marwaita-pop_os/default.nix
@@ -1,5 +1,5 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitHub
 , gdk-pixbuf
 , gtk-engine-murrine
@@ -7,7 +7,7 @@
 , librsvg
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "marwaita-pop_os";
   version = "10.3";
 
diff --git a/pkgs/data/themes/marwaita-ubuntu/default.nix b/pkgs/data/themes/marwaita-ubuntu/default.nix
index f98e112678ce..33b863e61453 100644
--- a/pkgs/data/themes/marwaita-ubuntu/default.nix
+++ b/pkgs/data/themes/marwaita-ubuntu/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv
+{ lib, stdenvNoCC
 , fetchFromGitHub
 , gdk-pixbuf
 , gtk-engine-murrine
@@ -6,7 +6,7 @@
 , librsvg
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "marwaita-ubuntu";
   version = "1.7";
 
diff --git a/pkgs/data/themes/marwaita/default.nix b/pkgs/data/themes/marwaita/default.nix
index 7a1b79d6d97c..824e5ebce336 100644
--- a/pkgs/data/themes/marwaita/default.nix
+++ b/pkgs/data/themes/marwaita/default.nix
@@ -1,5 +1,5 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitHub
 , gdk-pixbuf
 , gtk-engine-murrine
@@ -7,7 +7,7 @@
 , librsvg
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "marwaita";
   version = "12.0";
 
diff --git a/pkgs/data/themes/materia-theme/default.nix b/pkgs/data/themes/materia-theme/default.nix
index da79f68638b9..c87ca7ccfe60 100644
--- a/pkgs/data/themes/materia-theme/default.nix
+++ b/pkgs/data/themes/materia-theme/default.nix
@@ -1,5 +1,5 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitHub
 , meson
 , ninja
@@ -10,7 +10,7 @@
 , librsvg
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "materia-theme";
   version = "20210322";
 
diff --git a/pkgs/data/themes/numix-sx/default.nix b/pkgs/data/themes/numix-sx/default.nix
index ee887cbadee1..5076d4f046c9 100644
--- a/pkgs/data/themes/numix-sx/default.nix
+++ b/pkgs/data/themes/numix-sx/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, gtk-engine-murrine }:
+{ lib, stdenvNoCC, fetchurl, gtk-engine-murrine }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   version = "2017-04-24";
   pname = "numix-sx-gtk-theme";
 
diff --git a/pkgs/data/themes/skeu/default.nix b/pkgs/data/themes/skeu/default.nix
index d8b0c1896572..cb45721407b4 100644
--- a/pkgs/data/themes/skeu/default.nix
+++ b/pkgs/data/themes/skeu/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv
+{ lib, stdenvNoCC
 , fetchFromGitHub
 , gdk-pixbuf
 , gtk-engine-murrine
@@ -6,7 +6,7 @@
 , librsvg
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "skeu";
   version = "0.5.1";
 
diff --git a/pkgs/data/themes/venta/default.nix b/pkgs/data/themes/venta/default.nix
index 1f739c660060..d85d24fa212a 100644
--- a/pkgs/data/themes/venta/default.nix
+++ b/pkgs/data/themes/venta/default.nix
@@ -1,5 +1,5 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitHub
 , gdk-pixbuf
 , gtk-engine-murrine
@@ -7,7 +7,7 @@
 , librsvg
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "venta";
   version = "0.7.1";
 
diff --git a/pkgs/desktops/gnome/extensions/paperwm/default.nix b/pkgs/desktops/gnome/extensions/paperwm/default.nix
index 627c4b3f2c3f..0df14062514c 100644
--- a/pkgs/desktops/gnome/extensions/paperwm/default.nix
+++ b/pkgs/desktops/gnome/extensions/paperwm/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenvNoCC, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "gnome-shell-extension-paperwm";
   version = "38.1";
 
diff --git a/pkgs/desktops/gnome/extensions/pidgin-im-integration/default.nix b/pkgs/desktops/gnome/extensions/pidgin-im-integration/default.nix
index 92e0bfe94d70..a6a93f3e59fc 100644
--- a/pkgs/desktops/gnome/extensions/pidgin-im-integration/default.nix
+++ b/pkgs/desktops/gnome/extensions/pidgin-im-integration/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, glib, gnome }:
+{ lib, stdenvNoCC, fetchFromGitHub, glib, gnome }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "gnome-shell-extension-pidgin-im-integration";
   version = "32";
 
diff --git a/pkgs/desktops/gnome/extensions/sound-output-device-chooser/default.nix b/pkgs/desktops/gnome/extensions/sound-output-device-chooser/default.nix
index cf4b916b2010..e1c7c94fb817 100644
--- a/pkgs/desktops/gnome/extensions/sound-output-device-chooser/default.nix
+++ b/pkgs/desktops/gnome/extensions/sound-output-device-chooser/default.nix
@@ -1,11 +1,11 @@
-{ lib, stdenv
+{ lib, stdenvNoCC
 , substituteAll
 , fetchFromGitHub
 , libpulseaudio
 , python3
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "gnome-shell-extension-sound-output-device-chooser";
   version = "39";
 
diff --git a/pkgs/desktops/gnome/extensions/window-corner-preview/default.nix b/pkgs/desktops/gnome/extensions/window-corner-preview/default.nix
index ef0e22b7abed..b789d44fc87c 100644
--- a/pkgs/desktops/gnome/extensions/window-corner-preview/default.nix
+++ b/pkgs/desktops/gnome/extensions/window-corner-preview/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, gnome }:
+{ lib, stdenvNoCC, fetchFromGitHub, gnome }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "gnome-shell-extension-window-corner-preview";
   version = "unstable-2019-04-03";
 
diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
index 7953105951c6..d2e631e7f3aa 100644
--- a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
@@ -1,7 +1,7 @@
 { wrapGAppsHook
 , glib
 , lib
-, stdenv
+, stdenvNoCC
 , xorg
 , switchboard
 , switchboardPlugs
@@ -18,7 +18,7 @@ let
 
   testingName = lib.optionalString (testName != null) "${testName}-";
 in
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   name = "${testingName}${switchboard.name}-with-plugs";
 
   src = null;
diff --git a/pkgs/games/dxx-rebirth/assets.nix b/pkgs/games/dxx-rebirth/assets.nix
index b214d49659b6..1bd9d2acbb54 100644
--- a/pkgs/games/dxx-rebirth/assets.nix
+++ b/pkgs/games/dxx-rebirth/assets.nix
@@ -1,9 +1,9 @@
-{ lib, stdenv, requireFile, gogUnpackHook }:
+{ lib, stdenvNoCC, requireFile, gogUnpackHook }:
 
 let
   generic = ver: source: let
     pname = "descent${toString ver}";
-  in stdenv.mkDerivation rec {
+  in stdenvNoCC.mkDerivation rec {
     name = "${pname}-assets-${version}";
     version = "2.0.0.7";
 
diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 74702a973397..d0662de324eb 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, makeDesktopItem
+{ lib, stdenvNoCC, fetchurl, makeWrapper, makeDesktopItem
 , alsa-lib, libpulseaudio, libX11, libXcursor, libXinerama, libXrandr, libXi, libGL
 , libSM, libICE, libXext, factorio-utils
 , releaseType
@@ -64,7 +64,7 @@ let
   versions = importJSON ./versions.json;
   binDists = makeBinDists versions;
 
-  actual = binDists.${stdenv.hostPlatform.system}.${releaseType}.${branch} or (throw "Factorio ${releaseType}-${branch} binaries for ${stdenv.hostPlatform.system} are not available for download.");
+  actual = binDists.${stdenvNoCC.hostPlatform.system}.${releaseType}.${branch} or (throw "Factorio ${releaseType}-${branch} binaries for ${stdenvNoCC.hostPlatform.system} are not available for download.");
 
   makeBinDists = versions:
     let f = path: name: value:
@@ -242,4 +242,4 @@ let
     };
   };
 
-in stdenv.mkDerivation (releases.${releaseType})
+in stdenvNoCC.mkDerivation (releases.${releaseType})
diff --git a/pkgs/games/scummvm/games.nix b/pkgs/games/scummvm/games.nix
index 2ffd176ccf6e..1d4c709b8dc5 100644
--- a/pkgs/games/scummvm/games.nix
+++ b/pkgs/games/scummvm/games.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, makeDesktopItem, unzip, writeText
+{ stdenvNoCC, lib, fetchurl, makeDesktopItem, unzip, writeText
 , scummvm, runtimeShell }:
 
 let
@@ -25,7 +25,7 @@ let
     let
       attrs' = builtins.removeAttrs attrs [ "plong" "pshort" "pcode" "description" "docs" "files" "version" ];
       pname = lib.replaceStrings [ " " ":" ] [ "-" "" ] (lib.toLower plong);
-    in stdenv.mkDerivation ({
+    in stdenvNoCC.mkDerivation ({
       name = "${pname}-${version}";
 
       nativeBuildInputs = [ unzip ];
diff --git a/pkgs/games/steam/steamcmd.nix b/pkgs/games/steam/steamcmd.nix
index 1c834f1c2ea6..9e035e1736a1 100644
--- a/pkgs/games/steam/steamcmd.nix
+++ b/pkgs/games/steam/steamcmd.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchurl, steam-run, bash, coreutils
+{ lib, stdenvNoCC, fetchurl, steam-run, bash, coreutils
 , steamRoot ? "~/.local/share/Steam"
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "steamcmd";
   version = "20180104"; # According to steamcmd_linux.tar.gz mtime
 
diff --git a/pkgs/servers/grocy/default.nix b/pkgs/servers/grocy/default.nix
index b1a37c9dd2a4..e6fb486628c2 100644
--- a/pkgs/servers/grocy/default.nix
+++ b/pkgs/servers/grocy/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, unzip, nixosTests }:
+{ lib, stdenvNoCC, fetchurl, unzip, nixosTests }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "grocy";
   version = "3.1.3";
 
diff --git a/pkgs/servers/http/jetty/default.nix b/pkgs/servers/http/jetty/default.nix
index 25eb0c6312cb..30599f52717e 100644
--- a/pkgs/servers/http/jetty/default.nix
+++ b/pkgs/servers/http/jetty/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenvNoCC, fetchurl }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "jetty";
   version = "9.4.43.v20210629";
   src = fetchurl {
diff --git a/pkgs/servers/jicofo/default.nix b/pkgs/servers/jicofo/default.nix
index 5657d6511323..d59d3347730f 100644
--- a/pkgs/servers/jicofo/default.nix
+++ b/pkgs/servers/jicofo/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, dpkg, jre_headless, nixosTests }:
+{ lib, stdenvNoCC, fetchurl, dpkg, jre_headless, nixosTests }:
 
 let
   pname = "jicofo";
@@ -8,7 +8,7 @@ let
     sha256 = "MVlGD2l0e1a2AtYPU1fkBoEfdPhjf2nOehAcacQl4Jk=";
   };
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   inherit pname version src;
 
   dontBuild = true;
diff --git a/pkgs/servers/jitsi-videobridge/default.nix b/pkgs/servers/jitsi-videobridge/default.nix
index 7c2d8b80de0c..c522aef8ff41 100644
--- a/pkgs/servers/jitsi-videobridge/default.nix
+++ b/pkgs/servers/jitsi-videobridge/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, dpkg, jre_headless, nixosTests }:
+{ lib, stdenvNoCC, fetchurl, makeWrapper, dpkg, jre_headless, nixosTests }:
 
 let
   pname = "jitsi-videobridge2";
@@ -8,7 +8,7 @@ let
     sha256 = "0SLaCIjMN2/+Iushyz8OQpRHHBYVqn6+DpwNGbQEzy4=";
   };
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   inherit pname version src;
 
   dontBuild = true;
diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
index a674aca2a37a..945f4aac557a 100644
--- a/pkgs/servers/monitoring/icinga2/default.nix
+++ b/pkgs/servers/monitoring/icinga2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, runCommand, lib, fetchFromGitHub, fetchpatch, cmake, flex, bison, systemd
+{ stdenv, stdenvNoCC, runCommand, lib, fetchFromGitHub, fetchpatch, cmake, flex, bison, systemd
 , boost, openssl, patchelf, mariadb-connector-c, postgresql, zlib, tzdata
 # Databases
 , withMysql ? true, withPostgresql ? false
diff --git a/pkgs/servers/monitoring/longview/default.nix b/pkgs/servers/monitoring/longview/default.nix
index 5d05dfd1ebb6..21c5482ef2ce 100644
--- a/pkgs/servers/monitoring/longview/default.nix
+++ b/pkgs/servers/monitoring/longview/default.nix
@@ -1,6 +1,6 @@
-{lib, stdenv, fetchFromGitHub, perl, perlPackages, makeWrapper, glibc }:
+{lib, stdenvNoCC, fetchFromGitHub, perl, perlPackages, makeWrapper, glibc }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   version = "1.1.5";
   pname = "longview";
 
diff --git a/pkgs/servers/monitoring/plugins/wmic-bin.nix b/pkgs/servers/monitoring/plugins/wmic-bin.nix
index e091727e48e2..b3b2cf2860a1 100644
--- a/pkgs/servers/monitoring/plugins/wmic-bin.nix
+++ b/pkgs/servers/monitoring/plugins/wmic-bin.nix
@@ -1,6 +1,6 @@
-{ stdenv, lib, fetchFromGitHub, autoPatchelfHook, popt }:
+{ stdenvNoCC, lib, fetchFromGitHub, autoPatchelfHook, popt }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "wmic-bin";
   version = "0.5.0";
 
diff --git a/pkgs/servers/monitoring/plugins/wmiplus/default.nix b/pkgs/servers/monitoring/plugins/wmiplus/default.nix
index 00474e12b9ac..53f0fe3811c9 100644
--- a/pkgs/servers/monitoring/plugins/wmiplus/default.nix
+++ b/pkgs/servers/monitoring/plugins/wmiplus/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, perlPackages, txt2man
+{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, perlPackages, txt2man
 , monitoring-plugins
 , wmic-bin ? null }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "check-wmiplus";
   version = "1.65";
 
diff --git a/pkgs/servers/monitoring/prometheus/knot-exporter.nix b/pkgs/servers/monitoring/prometheus/knot-exporter.nix
index f0b6055f2ba0..c18bc5fb9635 100644
--- a/pkgs/servers/monitoring/prometheus/knot-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/knot-exporter.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchFromGitHub, lib, python3, nixosTests }:
+{ stdenvNoCC, fetchFromGitHub, lib, python3, nixosTests }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "knot-exporter";
   version = "unstable-2021-08-21";
 
diff --git a/pkgs/servers/pulseaudio/hsphfpd.nix b/pkgs/servers/pulseaudio/hsphfpd.nix
index bcb3934fb7b7..0d175526a6b8 100644
--- a/pkgs/servers/pulseaudio/hsphfpd.nix
+++ b/pkgs/servers/pulseaudio/hsphfpd.nix
@@ -1,9 +1,9 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, perlPackages }:
+{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, perlPackages }:
 
 let
   perlLibs = with perlPackages; [ NetDBus XMLTwig XMLParser ];
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "hsphfpd";
   version = "2020-12-05";
 
diff --git a/pkgs/servers/roundcube/default.nix b/pkgs/servers/roundcube/default.nix
index 285db86a133c..482707f3af38 100644
--- a/pkgs/servers/roundcube/default.nix
+++ b/pkgs/servers/roundcube/default.nix
@@ -1,6 +1,6 @@
-{ fetchurl, lib, stdenv, buildEnv, roundcube, roundcubePlugins }:
+{ fetchurl, lib, stdenvNoCC, buildEnv, roundcube, roundcubePlugins }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "roundcube";
   version = "1.5.2";
 
diff --git a/pkgs/servers/sickbeard/sickgear.nix b/pkgs/servers/sickbeard/sickgear.nix
index d55888066a00..d4d4791ddb3c 100644
--- a/pkgs/servers/sickbeard/sickgear.nix
+++ b/pkgs/servers/sickbeard/sickgear.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchFromGitHub, python3, makeWrapper }:
+{ lib, stdenvNoCC, fetchFromGitHub, python3, makeWrapper }:
 
 let
   pythonEnv = python3.withPackages(ps: with ps; [ cheetah3 ]);
-in stdenv.mkDerivation rec {
+in stdenvNoCC.mkDerivation rec {
   pname = "sickgear";
   version = "0.25.11";
 
diff --git a/pkgs/servers/tt-rss/theme-feedly/default.nix b/pkgs/servers/tt-rss/theme-feedly/default.nix
index ac0642261bfd..0f8fd377767a 100644
--- a/pkgs/servers/tt-rss/theme-feedly/default.nix
+++ b/pkgs/servers/tt-rss/theme-feedly/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenvNoCC, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "tt-rss-theme-feedly";
   version = "2.8.2";
 
diff --git a/pkgs/servers/web-apps/discourse/mail_receiver/default.nix b/pkgs/servers/web-apps/discourse/mail_receiver/default.nix
index c1a3a2df1064..73b677c702d5 100644
--- a/pkgs/servers/web-apps/discourse/mail_receiver/default.nix
+++ b/pkgs/servers/web-apps/discourse/mail_receiver/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, lib, fetchFromGitHub, ruby, makeWrapper, replace }:
+{ stdenvNoCC, lib, fetchFromGitHub, ruby, makeWrapper, replace }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "discourse-mail-receiver";
   version = "4.0.7";
 
diff --git a/pkgs/servers/web-apps/jitsi-meet/default.nix b/pkgs/servers/web-apps/jitsi-meet/default.nix
index 9151202d94a9..9be52b42ebfd 100644
--- a/pkgs/servers/web-apps/jitsi-meet/default.nix
+++ b/pkgs/servers/web-apps/jitsi-meet/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, nixosTests }:
+{ lib, stdenvNoCC, fetchurl, nixosTests }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "jitsi-meet";
   version = "1.0.5415";
 
diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
index c3c0eb507855..76a4b3b8e76c 100644
--- a/pkgs/servers/web-apps/wallabag/default.nix
+++ b/pkgs/servers/web-apps/wallabag/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenvNoCC, fetchurl }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "wallabag";
   version = "2.4.2";
 
diff --git a/pkgs/servers/web-apps/wiki-js/default.nix b/pkgs/servers/web-apps/wiki-js/default.nix
index bfbe46388d2d..c9247fe0c693 100644
--- a/pkgs/servers/web-apps/wiki-js/default.nix
+++ b/pkgs/servers/web-apps/wiki-js/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, lib, nixosTests }:
+{ stdenvNoCC, fetchurl, lib, nixosTests }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "wiki-js";
   version = "2.5.268";
 
diff --git a/pkgs/shells/zsh/fzf-zsh/default.nix b/pkgs/shells/zsh/fzf-zsh/default.nix
index ac5cab94d4cb..ee82d2dd33eb 100644
--- a/pkgs/shells/zsh/fzf-zsh/default.nix
+++ b/pkgs/shells/zsh/fzf-zsh/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, fzf }:
+{ lib, stdenvNoCC, fetchFromGitHub, fzf }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "fzf-zsh-unstable";
   version = "2019-09-09";
 
diff --git a/pkgs/shells/zsh/gradle-completion/default.nix b/pkgs/shells/zsh/gradle-completion/default.nix
index bf5969d1300a..f39d345c8b2e 100644
--- a/pkgs/shells/zsh/gradle-completion/default.nix
+++ b/pkgs/shells/zsh/gradle-completion/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenvNoCC, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "gradle-completion";
   version = "1.4.1";
 
diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
index d35eb345dda9..f0e1bea75bc4 100644
--- a/pkgs/shells/zsh/zplug/default.nix
+++ b/pkgs/shells/zsh/zplug/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, lib, fetchFromGitHub }:
+{ stdenvNoCC, lib, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "zplug";
   version = "2.4.2";
 
diff --git a/pkgs/shells/zsh/zsh-bd/default.nix b/pkgs/shells/zsh/zsh-bd/default.nix
index f2c2dc90fb4e..797ad783dc03 100644
--- a/pkgs/shells/zsh/zsh-bd/default.nix
+++ b/pkgs/shells/zsh/zsh-bd/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub}:
+{ lib, stdenvNoCC, fetchFromGitHub}:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "zsh-bd";
   version = "2018-07-04";
 
diff --git a/pkgs/shells/zsh/zsh-you-should-use/default.nix b/pkgs/shells/zsh/zsh-you-should-use/default.nix
index 8019e75a8594..349e63e0ae9e 100644
--- a/pkgs/shells/zsh/zsh-you-should-use/default.nix
+++ b/pkgs/shells/zsh/zsh-you-should-use/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenvNoCC, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "zsh-you-should-use";
   version = "1.7.3";
 
diff --git a/pkgs/tools/text/epubcheck/default.nix b/pkgs/tools/text/epubcheck/default.nix
index 45196422ff54..97f83c99830c 100644
--- a/pkgs/tools/text/epubcheck/default.nix
+++ b/pkgs/tools/text/epubcheck/default.nix
@@ -1,7 +1,7 @@
-{ lib, stdenv, fetchzip
+{ lib, stdenvNoCC, fetchzip
 , jre, makeWrapper }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "epubcheck";
   version = "4.2.6";
 
diff --git a/pkgs/tools/text/gpt2tc/default.nix b/pkgs/tools/text/gpt2tc/default.nix
index 3714a4185485..33fa73512fc9 100644
--- a/pkgs/tools/text/gpt2tc/default.nix
+++ b/pkgs/tools/text/gpt2tc/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, autoPatchelfHook, python3 }:
+{ lib, stdenvNoCC, fetchurl, autoPatchelfHook, python3 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "gpt2tc";
   version = "2021-04-24";
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -D -m755 -t $out/lib libnc${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -D -m755 -t $out/lib libnc${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
     addAutoPatchelfSearchPath $out/lib
     install -D -m755 -t $out/bin gpt2tc
     install -T -m755 download_model.sh $out/bin/gpt2-download-model
diff --git a/pkgs/tools/text/jsawk/default.nix b/pkgs/tools/text/jsawk/default.nix
index 4efaf56ccf69..b6b1987ae2b9 100644
--- a/pkgs/tools/text/jsawk/default.nix
+++ b/pkgs/tools/text/jsawk/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, spidermonkey_78 }:
+{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, spidermonkey_78 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "jsawk";
   version = "1.5-pre";
   src = fetchFromGitHub {
diff --git a/pkgs/tools/text/txt2tags/default.nix b/pkgs/tools/text/txt2tags/default.nix
index eb299caade9c..4c0230eb6b0e 100644
--- a/pkgs/tools/text/txt2tags/default.nix
+++ b/pkgs/tools/text/txt2tags/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, python }:
+{ lib, stdenvNoCC, fetchurl, python }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   version = "2.6";
   pname = "txt2tags";
 
diff --git a/pkgs/tools/text/xml/basex/default.nix b/pkgs/tools/text/xml/basex/default.nix
index 92fde60c23c0..99e85b080125 100644
--- a/pkgs/tools/text/xml/basex/default.nix
+++ b/pkgs/tools/text/xml/basex/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, unzip, jre, coreutils, makeDesktopItem, copyDesktopItems }:
+{ lib, stdenvNoCC, fetchurl, unzip, jre, coreutils, makeDesktopItem, copyDesktopItems }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "basex";
   version = "9.6.3";
 
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ unzip copyDesktopItems ];
   buildInputs = [ jre ];
 
-  desktopItems = lib.optional (!stdenv.isDarwin) (makeDesktopItem {
+  desktopItems = lib.optional (!stdenvNoCC.isDarwin) (makeDesktopItem {
     name = "basex";
     exec = "basexgui %f";
     icon = "${./basex.svg}"; # icon copied from Ubuntu basex package
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
     # Use substitutions instead of wrapper scripts
     for file in "$out"/bin/*; do
-        sed -i -e "s|/usr/bin/env bash|${stdenv.shell}|" \
+        sed -i -e "s|/usr/bin/env bash|${stdenvNoCC.shell}|" \
                -e "s|java|${jre}/bin/java|" \
                -e "s|readlink|${coreutils}/bin/readlink|" \
                -e "s|dirname|${coreutils}/bin/dirname|" \
