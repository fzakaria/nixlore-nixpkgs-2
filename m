From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: patchPhase -> postPatch
Date: Tue, 19 Jul 2022 13:15:46 +0000
Message-ID: <182092.patch.a931b6b7df11@nixpkgs.nixlore.dev>
In-Reply-To: <182092@nixpkgs.nixlore.dev>
References: <182092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182092/commits/a931b6b7df11d96864941afb75282a0635b19858
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/AMB-plugins/default.nix             |  2 +-
 .../audio/FIL-plugins/default.nix             |  2 +-
 pkgs/applications/audio/MMA/default.nix       |  2 +-
 pkgs/applications/audio/aeolus/default.nix    |  4 +++-
 pkgs/applications/audio/bristol/default.nix   |  4 +++-
 .../audio/ladspa-plugins/default.nix          |  2 +-
 .../applications/audio/ladspa-sdk/default.nix |  2 +-
 .../magnetophonDSP/VoiceOfFaust/default.nix   |  2 +-
 pkgs/applications/audio/mooSpace/default.nix  |  4 +++-
 pkgs/applications/audio/ninjas2/default.nix   |  2 +-
 .../audio/nova-filters/default.nix            |  2 +-
 .../audio/pd-plugins/helmholtz/default.nix    |  2 +-
 .../audio/pd-plugins/mrpeach/default.nix      |  2 +-
 pkgs/applications/audio/picoloop/default.nix  |  2 +-
 pkgs/applications/audio/swh-lv2/default.nix   |  2 +-
 .../audio/wolf-shaper/default.nix             |  2 +-
 .../audio/x42-plugins/default.nix             |  2 +-
 .../editors/manuskript/default.nix            |  2 +-
 pkgs/applications/editors/qxw/default.nix     |  2 +-
 .../emulators/attract-mode/default.nix        |  2 +-
 .../emulators/termtekst/default.nix           |  2 +-
 pkgs/applications/gis/grass/default.nix       |  4 ++--
 .../graphics/jpegrescan/default.nix           |  2 +-
 .../graphics/minidjvu/default.nix             |  2 +-
 pkgs/applications/graphics/qview/default.nix  |  2 +-
 .../backends/brscan4/udev_rules_type1.nix     |  2 +-
 .../sane/backends/dsseries/default.nix        |  2 +-
 .../graphics/screencloud/default.nix          |  2 +-
 pkgs/applications/graphics/wings/default.nix  |  2 +-
 pkgs/applications/misc/ape/default.nix        |  2 +-
 pkgs/applications/misc/cbatticon/default.nix  |  2 +-
 pkgs/applications/misc/gv/default.nix         |  2 +-
 .../misc/k40-whisperer/default.nix            |  2 +-
 pkgs/applications/misc/pgmanage/default.nix   |  2 +-
 pkgs/applications/misc/posterazor/default.nix |  2 +-
 .../misc/redshift-plasma-applet/default.nix   |  2 +-
 pkgs/applications/misc/sleepyhead/default.nix |  2 +-
 pkgs/applications/misc/wordnet/default.nix    |  2 +-
 .../networking/browsers/chromium/default.nix  |  2 +-
 .../browsers/chromium/ungoogled.nix           |  2 +-
 .../browsers/firefox-bin/default.nix          |  2 +-
 .../networking/cluster/openshift/default.nix  |  2 +-
 .../mailreaders/thunderbird-bin/default.nix   |  2 +-
 .../networking/p2p/freenet/default.nix        |  2 +-
 .../networking/p2p/gnunet/gtk.nix             |  4 +++-
 .../networking/ps2client/default.nix          |  2 +-
 .../networking/qv2ray/default.nix             |  2 +-
 .../office/paperwork/openpaperwork-core.nix   |  2 +-
 .../office/paperwork/openpaperwork-gtk.nix    |  2 +-
 .../office/paperwork/paperwork-backend.nix    |  2 +-
 .../office/paperwork/paperwork-shell.nix      |  2 +-
 pkgs/applications/office/qnotero/default.nix  |  2 +-
 pkgs/applications/office/timeline/default.nix |  2 +-
 .../science/astronomy/astrolog/default.nix    |  2 +-
 .../science/biology/kent/default.nix          |  2 +-
 .../science/biology/seaview/default.nix       |  5 ++++-
 .../science/chemistry/jmol/default.nix        |  2 +-
 .../science/electronics/tkgate/1.x.nix        |  2 +-
 .../science/logic/cryptoverif/default.nix     |  2 +-
 .../science/logic/mcy/default.nix             |  3 ++-
 .../science/logic/metis-prover/default.nix    |  4 +++-
 .../science/logic/symbiyosys/default.nix      |  2 +-
 .../applications/science/math/LiE/default.nix |  2 +-
 .../science/math/cplex/default.nix            |  2 +-
 .../science/math/hmetis/default.nix           |  2 +-
 .../science/math/palp/default.nix             |  2 +-
 .../science/math/singular/default.nix         |  2 +-
 .../cool-retro-term/default.nix               |  2 +-
 .../git-and-tools/darcs-to-git/default.nix    |  2 +-
 .../sparkleshare/default.nix                  |  2 +-
 .../version-management/tkrev/default.nix      |  2 +-
 .../video/dvd-slideshow/default.nix           |  2 +-
 .../video/qstopmotion/default.nix             |  2 +-
 .../window-managers/dzen2/default.nix         |  2 +-
 pkgs/data/fonts/google-fonts/default.nix      |  2 +-
 pkgs/data/fonts/ricty/default.nix             |  2 +-
 pkgs/development/compilers/bigloo/default.nix |  2 +-
 pkgs/development/compilers/chez/default.nix   |  2 +-
 .../development/compilers/gprolog/default.nix |  2 +-
 .../development/compilers/mercury/default.nix |  2 +-
 .../development/compilers/nextpnr/default.nix |  2 +-
 .../development/compilers/shaderc/default.nix |  2 +-
 pkgs/development/compilers/smlnj/default.nix  |  2 +-
 .../embedded/fpga/icestorm/default.nix        |  2 +-
 .../interpreters/gnu-apl/default.nix          |  2 +-
 .../interpreters/picolisp/default.nix         |  2 +-
 .../interpreters/tinyscheme/default.nix       |  2 +-
 .../development/libraries/SDL_gpu/default.nix |  2 +-
 pkgs/development/libraries/acl/default.nix    |  2 +-
 .../audio/zita-convolver/default.nix          |  2 +-
 .../libraries/bash/bash-preexec/default.nix   |  2 +-
 pkgs/development/libraries/ctpp2/default.nix  |  2 +-
 pkgs/development/libraries/dclxvi/default.nix |  2 +-
 .../libraries/freenect/default.nix            |  2 +-
 pkgs/development/libraries/geis/default.nix   |  2 +-
 .../libraries/ggz_base_libs/default.nix       |  2 +-
 pkgs/development/libraries/glew/1.10.nix      |  2 +-
 .../libraries/gsettings-qt/default.nix        |  2 +-
 pkgs/development/libraries/gsm/default.nix    |  2 +-
 pkgs/development/libraries/hawknl/default.nix |  2 +-
 .../development/libraries/incrtcl/default.nix |  2 +-
 .../libraries/iso-codes/default.nix           |  2 +-
 pkgs/development/libraries/levmar/default.nix |  2 +-
 pkgs/development/libraries/libcec/default.nix |  2 +-
 .../libraries/libclthreads/default.nix        |  2 +-
 .../libraries/libclxclient/default.nix        |  2 +-
 .../development/libraries/libftdi/default.nix |  2 +-
 .../libraries/libhdhomerun/default.nix        |  2 +-
 .../libraries/libndctl/default.nix            |  2 +-
 .../libraries/libpseudo/default.nix           |  2 +-
 .../libraries/libqalculate/default.nix        |  2 +-
 .../development/libraries/librseq/default.nix |  2 +-
 .../libraries/libseccomp/default.nix          |  2 +-
 .../libraries/libvterm/default.nix            |  2 +-
 .../libraries/libx86emu/default.nix           |  2 +-
 pkgs/development/libraries/physfs/default.nix |  2 +-
 pkgs/development/libraries/pmdk/default.nix   |  4 +++-
 pkgs/development/libraries/ptex/default.nix   |  2 +-
 .../libraries/qmlbox2d/default.nix            |  2 +-
 .../libraries/qt-mobility/default.nix         |  2 +-
 .../development/libraries/rep-gtk/default.nix |  2 +-
 .../libraries/webrtc-audio-processing/0.3.nix |  2 +-
 .../webrtc-audio-processing/default.nix       |  2 +-
 .../libraries/wlroots/protocols.nix           |  2 +-
 pkgs/development/libraries/xavs/default.nix   |  2 +-
 pkgs/development/misc/rpiboot/default.nix     |  2 +-
 .../octave-modules/fits/default.nix           |  2 +-
 .../octave-modules/level-set/default.nix      |  2 +-
 .../octave-modules/octclip/default.nix        |  2 +-
 .../octave-modules/octproj/default.nix        |  2 +-
 .../octave-modules/quaternion/default.nix     |  2 +-
 .../octave-modules/strings/default.nix        |  2 +-
 .../python-modules/aafigure/default.nix       |  2 +-
 .../python-modules/acme-tiny/default.nix      |  2 +-
 .../python-modules/clf/default.nix            |  2 +-
 .../python-modules/clldutils/default.nix      |  2 +-
 .../python-modules/compiledb/default.nix      |  2 +-
 .../python-modules/csvw/default.nix           |  2 +-
 .../python-modules/discid/default.nix         |  2 +-
 .../python-modules/discordpy/default.nix      |  2 +-
 .../python-modules/dkimpy/default.nix         |  2 +-
 .../python-modules/etcd/default.nix           |  2 +-
 .../python-modules/evdev/default.nix          |  2 +-
 .../python-modules/flask-assets/default.nix   |  2 +-
 .../python-modules/fusepy/default.nix         |  2 +-
 .../python-modules/geoip2/default.nix         |  2 +-
 .../python-modules/gnureadline/default.nix    |  2 +-
 .../python-modules/grammalecte/default.nix    |  4 +---
 .../jaraco_collections/default.nix            |  2 +-
 .../python-modules/kaggle/default.nix         |  2 +-
 .../python-modules/magic/default.nix          |  2 +-
 .../python-modules/mailchimp/default.nix      |  2 +-
 .../python-modules/meinheld/default.nix       |  2 +-
 .../python-modules/monotonic/default.nix      |  2 +-
 .../python-modules/napalm/hp-procurve.nix     |  2 +-
 .../python-modules/ofxclient/default.nix      |  2 +-
 .../python-modules/podcats/default.nix        |  2 +-
 .../python-modules/pyads/default.nix          |  2 +-
 .../python-modules/pyopengl/default.nix       |  2 +-
 .../python-modules/pytest-ansible/default.nix |  2 +-
 .../python-modules/python-gnupg/default.nix   |  2 +-
 .../python-modules/pythondialog/default.nix   |  2 +-
 .../python-modules/pyverilog/default.nix      |  2 +-
 .../python-modules/requests-mock/default.nix  |  2 +-
 .../requestsexceptions/default.nix            |  2 +-
 .../python-modules/segments/default.nix       |  2 +-
 .../python-modules/sigtools/default.nix       |  4 +++-
 .../python-modules/solo-python/default.nix    |  2 +-
 .../python-modules/sparqlwrapper/default.nix  |  2 +-
 .../python-modules/statsd/default.nix         |  2 +-
 .../python-modules/telethon/default.nix       |  2 +-
 .../python-modules/txgithub/default.nix       |  2 +-
 .../python-modules/websockets/default.nix     |  2 +-
 .../python-modules/xcffib/default.nix         |  2 +-
 .../python-modules/ydiff/default.nix          |  2 +-
 .../python2-modules/pysqlite/default.nix      |  2 +-
 pkgs/development/tools/abuild/default.nix     |  2 +-
 .../tools/analysis/valkyrie/default.nix       |  2 +-
 pkgs/development/tools/dapper/default.nix     |  2 +-
 pkgs/development/tools/hexio/default.nix      |  2 +-
 .../literate-programming/nuweb/default.nix    |  2 +-
 .../tools/misc/abi-dumper/default.nix         |  2 +-
 pkgs/development/tools/misc/cflow/default.nix |  2 +-
 pkgs/development/tools/misc/premake/5.nix     |  2 +-
 .../tools/misc/sloccount/default.nix          |  2 +-
 pkgs/development/tools/misc/tet/default.nix   |  4 +++-
 .../development/tools/pgformatter/default.nix |  2 +-
 .../tools/sauce-connect/default.nix           |  2 +-
 pkgs/development/web/kcgi/default.nix         |  4 ++--
 pkgs/games/20kly/default.nix                  |  2 +-
 pkgs/games/alienarena/default.nix             |  2 +-
 pkgs/games/among-sus/default.nix              |  2 +-
 pkgs/games/colobot/data.nix                   |  2 +-
 pkgs/games/dhewm3/default.nix                 |  2 +-
 pkgs/games/egoboo/default.nix                 |  2 +-
 pkgs/games/galaxis/default.nix                |  2 +-
 pkgs/games/newtonwars/default.nix             |  2 +-
 pkgs/games/oilrush/default.nix                |  2 +-
 pkgs/games/openlierox/default.nix             |  2 +-
 pkgs/games/pentobi/default.nix                |  2 +-
 pkgs/games/teetertorture/default.nix          |  2 +-
 pkgs/games/xconq/default.nix                  |  2 +-
 pkgs/games/xtris/default.nix                  |  2 +-
 .../drivers/brgenml1cupswrapper/default.nix   |  2 +-
 .../misc/cups/drivers/brgenml1lpr/default.nix |  2 +-
 pkgs/misc/cups/drivers/estudio/default.nix    |  2 +-
 .../drivers/mfcj470dwcupswrapper/default.nix  |  2 +-
 pkgs/misc/drivers/moltengamepad/default.nix   |  2 +-
 pkgs/misc/sailsd/default.nix                  |  2 +-
 .../screensavers/i3lock-pixeled/default.nix   |  2 +-
 .../linux/915resolution/default.nix           |  5 ++++-
 .../linux/alsa-project/alsa-tools/default.nix |  2 +-
 pkgs/os-specific/linux/anbox/default.nix      |  2 +-
 pkgs/os-specific/linux/beefi/default.nix      |  2 +-
 .../linux/cpufrequtils/default.nix            |  2 +-
 pkgs/os-specific/linux/cpuid/default.nix      |  2 +-
 pkgs/os-specific/linux/intel-ocl/default.nix  |  6 +----
 pkgs/os-specific/linux/lightum/default.nix    |  2 +-
 pkgs/os-specific/linux/otpw/default.nix       |  2 +-
 pkgs/os-specific/linux/pam_ccreds/default.nix |  2 +-
 .../os-specific/linux/pcmciautils/default.nix |  2 +-
 pkgs/os-specific/linux/perf-tools/default.nix |  2 +-
 pkgs/os-specific/linux/radeontop/default.nix  |  2 +-
 pkgs/os-specific/linux/tuna/default.nix       |  2 +-
 pkgs/os-specific/linux/v86d/default.nix       |  2 +-
 pkgs/servers/dns/nsd/default.nix              |  2 +-
 pkgs/servers/foundationdb/python.nix          |  2 +-
 .../http/apache-modules/mod_wsgi/default.nix  |  2 +-
 .../servers/icingaweb2/theme-snow/default.nix |  2 +-
 pkgs/servers/klipper/default.nix              |  2 +-
 pkgs/servers/misc/taskserver/default.nix      |  2 +-
 pkgs/servers/uftp/default.nix                 |  2 +-
 pkgs/servers/web-apps/shaarli/default.nix     |  2 +-
 pkgs/tools/X11/ckbcomp/default.nix            |  2 +-
 pkgs/tools/X11/nitrogen/default.nix           |  2 +-
 pkgs/tools/X11/sselp/default.nix              |  2 +-
 pkgs/tools/archivers/zip/default.nix          |  2 +-
 pkgs/tools/audio/nanotts/default.nix          |  2 +-
 pkgs/tools/audio/patray/default.nix           |  2 +-
 pkgs/tools/backup/rsnapshot/default.nix       |  2 +-
 pkgs/tools/backup/tarsnap/default.nix         |  2 +-
 pkgs/tools/bluetooth/openobex/default.nix     |  2 +-
 pkgs/tools/filesystems/dduper/default.nix     |  2 +-
 .../tools/filesystems/extundelete/default.nix |  2 +-
 pkgs/tools/filesystems/fsfs/default.nix       |  2 +-
 pkgs/tools/filesystems/gitfs/default.nix      |  2 +-
 pkgs/tools/filesystems/ubidump/default.nix    |  2 +-
 pkgs/tools/graphics/dcraw/default.nix         |  2 +-
 pkgs/tools/graphics/exiftags/default.nix      |  2 +-
 pkgs/tools/graphics/icoutils/default.nix      |  2 +-
 pkgs/tools/graphics/pgf/default.nix           |  2 +-
 pkgs/tools/graphics/pngnq/default.nix         |  2 +-
 pkgs/tools/graphics/wkhtmltopdf/default.nix   |  2 +-
 pkgs/tools/misc/automirror/default.nix        |  6 +++--
 pkgs/tools/misc/cpuminer/default.nix          |  6 +++--
 pkgs/tools/misc/dumptorrent/default.nix       |  2 +-
 pkgs/tools/misc/foma/default.nix              |  2 +-
 pkgs/tools/misc/fsmark/default.nix            |  2 +-
 pkgs/tools/misc/heatseeker/default.nix        |  2 +-
 pkgs/tools/misc/pal/default.nix               |  2 +-
 pkgs/tools/misc/poweralertd/default.nix       |  2 +-
 pkgs/tools/misc/q-text-as-data/default.nix    |  2 +-
 pkgs/tools/misc/vorbisgain/default.nix        |  2 +-
 pkgs/tools/misc/xfstests/default.nix          |  2 +-
 pkgs/tools/networking/aircrack-ng/default.nix |  2 +-
 pkgs/tools/networking/argus/default.nix       |  2 +-
 .../globalprotect-openconnect/default.nix     |  2 +-
 pkgs/tools/networking/imapsync/default.nix    |  2 +-
 pkgs/tools/networking/iodine/default.nix      |  6 +++--
 pkgs/tools/networking/ipgrep/default.nix      |  2 +-
 .../networking/memtier-benchmark/default.nix  |  2 +-
 .../tools/networking/minio-client/default.nix |  2 +-
 pkgs/tools/networking/nettee/default.nix      |  2 +-
 pkgs/tools/networking/s4cmd/default.nix       |  2 +-
 pkgs/tools/networking/snabb/default.nix       |  2 +-
 pkgs/tools/networking/tinyfecvpn/default.nix  |  4 +---
 pkgs/tools/networking/wrk2/default.nix        |  2 +-
 .../tools/package-management/dpkg/default.nix |  2 +-
 .../security/chrome-token-signing/default.nix |  2 +-
 pkgs/tools/security/crowbar/default.nix       |  2 +-
 pkgs/tools/security/pass/extensions/otp.nix   |  2 +-
 pkgs/tools/security/passff-host/default.nix   |  2 +-
 pkgs/tools/security/pius/default.nix          |  2 +-
 pkgs/tools/security/radamsa/default.nix       |  2 +-
 pkgs/tools/security/rarcrack/default.nix      |  2 +-
 pkgs/tools/security/scrypt/default.nix        |  2 +-
 pkgs/tools/system/dog/default.nix             |  2 +-
 pkgs/tools/system/gt5/default.nix             |  2 +-
 pkgs/tools/system/ts/default.nix              |  2 +-
 pkgs/tools/system/vbetool/default.nix         |  2 +-
 pkgs/tools/text/grip-search/default.nix       |  2 +-
 pkgs/tools/text/multitran/data/default.nix    |  2 +-
 .../tools/text/multitran/libbtree/default.nix |  2 +-
 .../tools/text/multitran/libfacet/default.nix |  2 +-
 .../text/multitran/libmtquery/default.nix     |  2 +-
 .../text/multitran/libmtsupport/default.nix   |  2 +-
 pkgs/tools/text/multitran/mtutils/default.nix |  2 +-
 pkgs/tools/text/num-utils/default.nix         |  2 +-
 pkgs/tools/text/podiff/default.nix            |  2 +-
 pkgs/tools/text/xidel/default.nix             |  2 +-
 .../tools/wayland/wl-color-picker/default.nix |  2 +-
 pkgs/top-level/perl-packages.nix              | 22 +++++++++++--------
 302 files changed, 348 insertions(+), 323 deletions(-)

diff --git a/pkgs/applications/audio/AMB-plugins/default.nix b/pkgs/applications/audio/AMB-plugins/default.nix
index 8b03a97d1280..b02f0a73b0b0 100644
--- a/pkgs/applications/audio/AMB-plugins/default.nix
+++ b/pkgs/applications/audio/AMB-plugins/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ladspaH ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's@/usr/bin/install@install@g' Makefile
     sed -i 's@/bin/rm@rm@g' Makefile
     sed -i 's@/usr/lib/ladspa@$(out)/lib/ladspa@g' Makefile
diff --git a/pkgs/applications/audio/FIL-plugins/default.nix b/pkgs/applications/audio/FIL-plugins/default.nix
index 98fc3495d8f7..83d0d95ff211 100644
--- a/pkgs/applications/audio/FIL-plugins/default.nix
+++ b/pkgs/applications/audio/FIL-plugins/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ladspaH ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's@/usr/bin/install@install@g' Makefile
     sed -i 's@/bin/rm@rm@g' Makefile
     sed -i 's@/usr/lib/ladspa@$(out)/lib/ladspa@g' Makefile
diff --git a/pkgs/applications/audio/MMA/default.nix b/pkgs/applications/audio/MMA/default.nix
index 3034de750cf9..a43d5b4f50d0 100644
--- a/pkgs/applications/audio/MMA/default.nix
+++ b/pkgs/applications/audio/MMA/default.nix
@@ -12,7 +12,7 @@
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ python3 alsa-utils timidity ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's@/usr/bin/aplaymidi@/${alsa-utils}/bin/aplaymidi@g' mma-splitrec
     sed -i 's@/usr/bin/aplaymidi@/${alsa-utils}/bin/aplaymidi@g' util/mma-splitrec.py
     sed -i 's@/usr/bin/arecord@/${alsa-utils}/bin/arecord@g' mma-splitrec
diff --git a/pkgs/applications/audio/aeolus/default.nix b/pkgs/applications/audio/aeolus/default.nix
index d8ef7d2b4fa5..f3cb278ee2cc 100644
--- a/pkgs/applications/audio/aeolus/default.nix
+++ b/pkgs/applications/audio/aeolus/default.nix
@@ -16,7 +16,9 @@ stdenv.mkDerivation rec {
     libX11 libXft readline
   ];
 
-  patchPhase = ''sed "s@ldconfig.*@@" -i source/Makefile'';
+  postPatch = ''
+    sed "s@ldconfig.*@@" -i source/Makefile
+  '';
 
   preBuild = "cd source";
 
diff --git a/pkgs/applications/audio/bristol/default.nix b/pkgs/applications/audio/bristol/default.nix
index b96155cf688b..d9b4d9ab584e 100644
--- a/pkgs/applications/audio/bristol/default.nix
+++ b/pkgs/applications/audio/bristol/default.nix
@@ -15,7 +15,9 @@ stdenv.mkDerivation  rec {
     xorg.xorgproto
   ];
 
-  patchPhase = "sed -i '41,43d' libbristolaudio/audioEngineJack.c"; # disable alsa/iatomic
+  postPatch = ''
+    sed -i '41,43d' libbristolaudio/audioEngineJack.c # disable alsa/iatomic
+  '';
 
   configurePhase = "./configure --prefix=$out --enable-jack-default-audio --enable-jack-default-midi";
 
diff --git a/pkgs/applications/audio/ladspa-plugins/default.nix b/pkgs/applications/audio/ladspa-plugins/default.nix
index 491a18bba3ea..5214509384f2 100644
--- a/pkgs/applications/audio/ladspa-plugins/default.nix
+++ b/pkgs/applications/audio/ladspa-plugins/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkg-config ];
   buildInputs = [ fftw ladspaH libxml2 perlPackages.perl perlPackages.XMLParser ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs .
     patchShebangs ./metadata/
     cp ${automake}/share/automake-*/mkinstalldirs .
diff --git a/pkgs/applications/audio/ladspa-sdk/default.nix b/pkgs/applications/audio/ladspa-sdk/default.nix
index 47a36ed1b5df..738308e8106d 100644
--- a/pkgs/applications/audio/ladspa-sdk/default.nix
+++ b/pkgs/applications/audio/ladspa-sdk/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
     sha256 = "1vgx54cgsnc3ncl9qbgjbmq12c444xjafjkgr348h36j16draaa2";
   };
 
-  patchPhase = ''
+  postPatch = ''
     cd src
     sed -i 's@/usr/@$(out)/@g'  Makefile
     sed -i 's@-mkdirhier@mkdir -p@g'  Makefile
diff --git a/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix b/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
index 6bc8cff22615..c33486b54085 100644
--- a/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   runtimeInputs = [ pitchTracker ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "s@pd -nodac@${pitchTracker}/bin/pd -nodac@g" launchers/synthWrapper
     sed -i "s@../PureData/OscSendVoc.pd@$out/PureData/OscSendVoc.pd@g" launchers/pitchTracker
   '';
diff --git a/pkgs/applications/audio/mooSpace/default.nix b/pkgs/applications/audio/mooSpace/default.nix
index b7d7502d25ab..ab082e109b38 100644
--- a/pkgs/applications/audio/mooSpace/default.nix
+++ b/pkgs/applications/audio/mooSpace/default.nix
@@ -12,7 +12,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ faust2jaqt faust2lv2 ];
 
-  patchPhase = "mv ${pname}_faust.dsp ${pname}.dsp";
+  postPatch = ''
+    mv ${pname}_faust.dsp ${pname}.dsp
+  '';
 
   buildPhase = ''
     faust2jaqt -time -vec -t 0 ${pname}.dsp
diff --git a/pkgs/applications/audio/ninjas2/default.nix b/pkgs/applications/audio/ninjas2/default.nix
index 8fa5bed30661..3900fba1013e 100644
--- a/pkgs/applications/audio/ninjas2/default.nix
+++ b/pkgs/applications/audio/ninjas2/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs dpf/utils/generate-ttl.sh
   '';
 
diff --git a/pkgs/applications/audio/nova-filters/default.nix b/pkgs/applications/audio/nova-filters/default.nix
index 0fe6da9537da..ee179340d404 100644
--- a/pkgs/applications/audio/nova-filters/default.nix
+++ b/pkgs/applications/audio/nova-filters/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ pkg-config sconsPackages.scons_3_0_1 ];
   buildInputs = [ boost ladspaH ];
 
-  patchPhase = ''
+  postPatch = ''
     # remove TERM:
     sed -i -e '4d' SConstruct
     sed -i "s@mfpmath=sse@mfpmath=sse -I ${boost.dev}/include@g" SConstruct
diff --git a/pkgs/applications/audio/pd-plugins/helmholtz/default.nix b/pkgs/applications/audio/pd-plugins/helmholtz/default.nix
index 50455328f3a4..194257ae479e 100644
--- a/pkgs/applications/audio/pd-plugins/helmholtz/default.nix
+++ b/pkgs/applications/audio/pd-plugins/helmholtz/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     rm -rf __MACOSX
   '';
 
-  patchPhase = ''
+  postPatch = ''
     mkdir -p $out/helmholtz~
     sed -i "s@current: pd_darwin@current: pd_linux@g" Makefile
     sed -i "s@-Wl@@g" Makefile
diff --git a/pkgs/applications/audio/pd-plugins/mrpeach/default.nix b/pkgs/applications/audio/pd-plugins/mrpeach/default.nix
index 71f5e9438e1c..eed8c7459265 100644
--- a/pkgs/applications/audio/pd-plugins/mrpeach/default.nix
+++ b/pkgs/applications/audio/pd-plugins/mrpeach/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   hardeningDisable = [ "format" ];
 
-  patchPhase = ''
+  postPatch = ''
     for D in net osc
     do
       sed -i "s@prefix = /usr/local@prefix = $out@g" $D/Makefile
diff --git a/pkgs/applications/audio/picoloop/default.nix b/pkgs/applications/audio/picoloop/default.nix
index bd956963a468..07ceeab9e87a 100644
--- a/pkgs/applications/audio/picoloop/default.nix
+++ b/pkgs/applications/audio/picoloop/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace SDL_GUI.cpp \
     --replace "\"font.ttf\"" "\"$out/share/font.ttf\"" \
     --replace "\"font.bmp\"" "\"$out/share/font.bmp\""
diff --git a/pkgs/applications/audio/swh-lv2/default.nix b/pkgs/applications/audio/swh-lv2/default.nix
index 338877d2be21..8b1ea290e4db 100644
--- a/pkgs/applications/audio/swh-lv2/default.nix
+++ b/pkgs/applications/audio/swh-lv2/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-v6aJUWDbBZEmz0v6+cSCi/KhOYNUeK/MJLUSgzi39ng=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -e "s#xsltproc#${libxslt.bin}/bin/xsltproc#" -i Makefile
     sed -e "s#PREFIX = /usr/local#PREFIX = $out#" -i Makefile
   '';
diff --git a/pkgs/applications/audio/wolf-shaper/default.nix b/pkgs/applications/audio/wolf-shaper/default.nix
index b61ea3fc4d4b..8c4856f41543 100644
--- a/pkgs/applications/audio/wolf-shaper/default.nix
+++ b/pkgs/applications/audio/wolf-shaper/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     "BUILD_JACK=true"
   ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs ./dpf/utils/generate-ttl.sh
   '';
 
diff --git a/pkgs/applications/audio/x42-plugins/default.nix b/pkgs/applications/audio/x42-plugins/default.nix
index 4e2bb5600d3b..2357a005c45a 100644
--- a/pkgs/applications/audio/x42-plugins/default.nix
+++ b/pkgs/applications/audio/x42-plugins/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" "FONTFILE=${freefont_ttf}/share/fonts/truetype/FreeSansBold.ttf" ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs ./stepseq.lv2/gridgen.sh
     patchShebangs ./matrixmixer.lv2/genttl.sh
     patchShebangs ./matrixmixer.lv2/genhead.sh
diff --git a/pkgs/applications/editors/manuskript/default.nix b/pkgs/applications/editors/manuskript/default.nix
index 810d8365b5a7..b0ec5e9b1d03 100644
--- a/pkgs/applications/editors/manuskript/default.nix
+++ b/pkgs/applications/editors/manuskript/default.nix
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication rec {
     zlib
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace manuskript/ui/welcome.py \
       --replace sample-projects $out/share/${pname}/sample-projects
    '';
diff --git a/pkgs/applications/editors/qxw/default.nix b/pkgs/applications/editors/qxw/default.nix
index c36aba6d9bba..48a4cf873089 100644
--- a/pkgs/applications/editors/qxw/default.nix
+++ b/pkgs/applications/editors/qxw/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "DESTDIR=$(out)" ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's/ `dpkg-buildflags[^`]*`//g;
             /mkdir -p/d;
             s/cp -a/install -D/;
diff --git a/pkgs/applications/emulators/attract-mode/default.nix b/pkgs/applications/emulators/attract-mode/default.nix
index 4f560e64a1ab..336b3a723796 100644
--- a/pkgs/applications/emulators/attract-mode/default.nix
+++ b/pkgs/applications/emulators/attract-mode/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "s|prefix=/usr/local|prefix=$out|" Makefile
   '';
 
diff --git a/pkgs/applications/emulators/termtekst/default.nix b/pkgs/applications/emulators/termtekst/default.nix
index 56f56cffad97..91fd5a7e1502 100644
--- a/pkgs/applications/emulators/termtekst/default.nix
+++ b/pkgs/applications/emulators/termtekst/default.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [ ncurses requests ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace setup.py \
       --replace "assert" "assert 1==1 #"
     substituteInPlace src/tt \
diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index 23cee79b5e22..e9d00fab8592 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -30,8 +30,8 @@ stdenv.mkDerivation rec {
   patches = [ ./no_symbolic_links.patch ];
 
   # Correct mysql_config query
-  patchPhase = ''
-      substituteInPlace configure --replace "--libmysqld-libs" "--libs"
+  postPatch = ''
+    substituteInPlace configure --replace "--libmysqld-libs" "--libs"
   '';
 
   configureFlags = [
diff --git a/pkgs/applications/graphics/jpegrescan/default.nix b/pkgs/applications/graphics/jpegrescan/default.nix
index 7ec0e478a9b9..3b59f547b37d 100644
--- a/pkgs/applications/graphics/jpegrescan/default.nix
+++ b/pkgs/applications/graphics/jpegrescan/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "0cnl46z28lkqc5x27b8rpghvagahivrqcfvhzcsv9w1qs8qbd6dm";
   };
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs jpegrescan
   '';
 
diff --git a/pkgs/applications/graphics/minidjvu/default.nix b/pkgs/applications/graphics/minidjvu/default.nix
index f0693cc6121f..6743e3c42e12 100644
--- a/pkgs/applications/graphics/minidjvu/default.nix
+++ b/pkgs/applications/graphics/minidjvu/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0jmpvy4g68k6xgplj9zsl6brg6vi81mx3nx2x9hfbr1f4zh95j79";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i s,/usr/bin/gzip,gzip, Makefile.in
   '';
 
diff --git a/pkgs/applications/graphics/qview/default.nix b/pkgs/applications/graphics/qview/default.nix
index 7f4f4cc1a976..adbcaa9fbf15 100644
--- a/pkgs/applications/graphics/qview/default.nix
+++ b/pkgs/applications/graphics/qview/default.nix
@@ -26,7 +26,7 @@ mkDerivation rec {
     qtsvg
   ];
 
-  patchPhase = ''
+  postPatch = ''
     sed "s|/usr/|$out/|g" -i qView.pro
   '';
 
diff --git a/pkgs/applications/graphics/sane/backends/brscan4/udev_rules_type1.nix b/pkgs/applications/graphics/sane/backends/brscan4/udev_rules_type1.nix
index 05b018215bb1..787dbe299964 100644
--- a/pkgs/applications/graphics/sane/backends/brscan4/udev_rules_type1.nix
+++ b/pkgs/applications/graphics/sane/backends/brscan4/udev_rules_type1.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
      -  <http://ubuntuforums.org/showthread.php?t=1496878>
      -  <http://www.planet-libre.org/index.php?post_id=10937>
   */
-  patchPhase = ''
+  postPatch = ''
     sed -i -e s/SYSFS/ATTR/g opt/brother/scanner/udev-rules/type1/*.rules
   '';
 
diff --git a/pkgs/applications/graphics/sane/backends/dsseries/default.nix b/pkgs/applications/graphics/sane/backends/dsseries/default.nix
index 93e179d867d9..f156645afda7 100644
--- a/pkgs/applications/graphics/sane/backends/dsseries/default.nix
+++ b/pkgs/applications/graphics/sane/backends/dsseries/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     popd
   '';
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace etc/udev/rules.d/50-Brother_DSScanner.rules \
       --replace 'GROUP="users"' 'GROUP="scanner", ENV{libsane_matched}="yes"'
 
diff --git a/pkgs/applications/graphics/screencloud/default.nix b/pkgs/applications/graphics/screencloud/default.nix
index b62ca680cbc5..3947546e00bb 100644
--- a/pkgs/applications/graphics/screencloud/default.nix
+++ b/pkgs/applications/graphics/screencloud/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ qt4 quazip qt-mobility qxt python2Packages.python python2Packages.pycrypto ];
 
-  patchPhase = ''
+  postPatch = ''
     # Required to make the configure script work. Normally, screencloud's
     # CMakeLists file sets the install prefix to /opt by force. This is stupid
     # and breaks nix, so we force it to install where we want. Please don't
diff --git a/pkgs/applications/graphics/wings/default.nix b/pkgs/applications/graphics/wings/default.nix
index 53f658590739..4264e0a6aa79 100644
--- a/pkgs/applications/graphics/wings/default.nix
+++ b/pkgs/applications/graphics/wings/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   ERL_LIBS = "${cl}/lib/erlang/lib";
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's,-Werror ,,' e3d/Makefile
     sed -i 's,../../wings/,../,' icons/Makefile
     find plugins_src -mindepth 2 -type f -name "*.[eh]rl" -exec sed -i 's,wings/src/,../../src/,' {} \;
diff --git a/pkgs/applications/misc/ape/default.nix b/pkgs/applications/misc/ape/default.nix
index c359d606a859..a6e517178157 100644
--- a/pkgs/applications/misc/ape/default.nix
+++ b/pkgs/applications/misc/ape/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
      sha256 = "0xyvna2fbr18hi5yvm0zwh77q02dfna1g4g53z9mn2rmlfn2mhjh";
   };
 
-  patchPhase = ''
+  postPatch = ''
     # We move the file first to avoid "same file" error in the default case
     cp ${lexiconPath} new_lexicon.pl
     rm prolog/lexicon/clex_lexicon.pl
diff --git a/pkgs/applications/misc/cbatticon/default.nix b/pkgs/applications/misc/cbatticon/default.nix
index 4d189d1c37a4..eb01e8578a60 100644
--- a/pkgs/applications/misc/cbatticon/default.nix
+++ b/pkgs/applications/misc/cbatticon/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   buildInputs =  [ glib gtk3 libnotify ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's/ -Wno-format//g' Makefile
   '';
 
diff --git a/pkgs/applications/misc/gv/default.nix b/pkgs/applications/misc/gv/default.nix
index 851f2d80c976..6661f41c61e6 100644
--- a/pkgs/applications/misc/gv/default.nix
+++ b/pkgs/applications/misc/gv/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     libiconv
   ];
 
-  patchPhase = ''
+  postPatch = ''
     sed 's|\<gs\>|${ghostscriptX}/bin/gs|g' -i "src/"*.in
     sed 's|"gs"|"${ghostscriptX}/bin/gs"|g' -i "src/"*.c
   '';
diff --git a/pkgs/applications/misc/k40-whisperer/default.nix b/pkgs/applications/misc/k40-whisperer/default.nix
index b50a1751510e..156bb50dbe86 100644
--- a/pkgs/applications/misc/k40-whisperer/default.nix
+++ b/pkgs/applications/misc/k40-whisperer/default.nix
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace svg_reader.py \
       --replace '"/usr/bin/inkscape"' '"${inkscape}/bin/inkscape"'
   '';
diff --git a/pkgs/applications/misc/pgmanage/default.nix b/pkgs/applications/misc/pgmanage/default.nix
index b892ebb2a9e0..763f2106bfad 100644
--- a/pkgs/applications/misc/pgmanage/default.nix
+++ b/pkgs/applications/misc/pgmanage/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "1a1dbc32b3y0ph8ydf800h6pz7dg6g1gxgid4gffk7k58xj0c5yf";
   };
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs src/configure
   '';
 
diff --git a/pkgs/applications/misc/posterazor/default.nix b/pkgs/applications/misc/posterazor/default.nix
index 77e5e34899ea..bc80ae764a9a 100644
--- a/pkgs/applications/misc/posterazor/default.nix
+++ b/pkgs/applications/misc/posterazor/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   '';
 
   # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=667328
-  patchPhase = ''
+  postPatch = ''
     sed "s/\(#define CASESENSITIVESTRCMP strcasecmp\)/#include <unistd.h>\n\1/" -i FlPosteRazorDialog.cpp
   '';
 
diff --git a/pkgs/applications/misc/redshift-plasma-applet/default.nix b/pkgs/applications/misc/redshift-plasma-applet/default.nix
index 9bc39aaac4ff..40af066aad9e 100644
--- a/pkgs/applications/misc/redshift-plasma-applet/default.nix
+++ b/pkgs/applications/misc/redshift-plasma-applet/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     })
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace package/contents/ui/main.qml \
       --replace "redshiftCommand: 'redshift'" \
                 "redshiftCommand: '${redshift}/bin/redshift'" \
diff --git a/pkgs/applications/misc/sleepyhead/default.nix b/pkgs/applications/misc/sleepyhead/default.nix
index 63a45758d932..cff5edf97089 100644
--- a/pkgs/applications/misc/sleepyhead/default.nix
+++ b/pkgs/applications/misc/sleepyhead/default.nix
@@ -19,7 +19,7 @@ mkDerivation {
 
   nativeBuildInputs = [ wrapQtAppsHook ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs configure
   '';
 
diff --git a/pkgs/applications/misc/wordnet/default.nix b/pkgs/applications/misc/wordnet/default.nix
index 27694174d703..9a0e74f5e6cf 100644
--- a/pkgs/applications/misc/wordnet/default.nix
+++ b/pkgs/applications/misc/wordnet/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  patchPhase = ''
+  postPatch = ''
     sed "13i#define USE_INTERP_RESULT 1" -i src/stubs.c
   '';
 
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 5bd24faafe40..9fc294abb849 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -118,7 +118,7 @@ let
 
     PATCH_RPATH = mkrpath [ gcc.cc glib nspr nss ];
 
-    patchPhase = ''
+    postPatch = ''
       patchelf --set-rpath "$PATCH_RPATH" _platform_specific/linux_x64/libwidevinecdm.so
     '';
 
diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled.nix b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
index a8e84dae196d..2b288f896c69 100644
--- a/pkgs/applications/networking/browsers/chromium/ungoogled.nix
+++ b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i '/chromium-widevine/d' patches/series
   '';
 
diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index 5d221a9c70c2..3c2be15bf84d 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation {
   dontStrip = true;
   dontPatchELF = true;
 
-  patchPhase = ''
+  postPatch = ''
     # Don't download updates from Mozilla directly
     echo 'pref("app.update.auto", "false");' >> defaults/pref/channel-prefs.js
   '';
diff --git a/pkgs/applications/networking/cluster/openshift/default.nix b/pkgs/applications/networking/cluster/openshift/default.nix
index 89bbd0cb7d6d..f92bd1b1321c 100644
--- a/pkgs/applications/networking/cluster/openshift/default.nix
+++ b/pkgs/applications/networking/cluster/openshift/default.nix
@@ -26,7 +26,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs ./hack
   '';
 
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index 1630a8612bb1..2f37278614f9 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -156,7 +156,7 @@ stdenv.mkDerivation {
   dontStrip = true;
   dontPatchELF = true;
 
-  patchPhase = ''
+  postPatch = ''
     # Don't download updates from Mozilla directly
     echo 'pref("app.update.auto", "false");' >> defaults/pref/channel-prefs.js
   '';
diff --git a/pkgs/applications/networking/p2p/freenet/default.nix b/pkgs/applications/networking/p2p/freenet/default.nix
index a08ea4b8bbc2..71fe0a3abbec 100644
--- a/pkgs/applications/networking/p2p/freenet/default.nix
+++ b/pkgs/applications/networking/p2p/freenet/default.nix
@@ -28,7 +28,7 @@ let
       sha256 = "0wddkfyhsgs7bcq9svicz6l0a35yv82yqzmji3c345hg4hbch3kb";
     };
 
-    patchPhase = ''
+    postPatch = ''
       cp ${freenet_ext} lib/freenet/freenet-ext.jar
       cp ${bcprov} lib/bcprov-${bcprov_version}.jar
 
diff --git a/pkgs/applications/networking/p2p/gnunet/gtk.nix b/pkgs/applications/networking/p2p/gnunet/gtk.nix
index 369244604a88..c07b871eb58a 100644
--- a/pkgs/applications/networking/p2p/gnunet/gtk.nix
+++ b/pkgs/applications/networking/p2p/gnunet/gtk.nix
@@ -38,7 +38,9 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-gnunet=${gnunet}" ];
 
-  patchPhase = "patchShebangs pixmaps/icon-theme-installer";
+  postPatch = ''
+    patchShebangs pixmaps/icon-theme-installer
+  '';
 
   meta = gnunet.meta // {
     description = "GNUnet GTK User Interface";
diff --git a/pkgs/applications/networking/ps2client/default.nix b/pkgs/applications/networking/ps2client/default.nix
index 87d4e75c33e3..753c5187e10e 100644
--- a/pkgs/applications/networking/ps2client/default.nix
+++ b/pkgs/applications/networking/ps2client/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     sha256 = "1rlmns44pxm6dkh6d3cz9sw8v7pvi53r7r5r3kgwdzkhixjj0cdg";
   };
 
-  patchPhase = ''
+  postPatch = ''
    sed -i -e "s|-I/usr/include||g" -e "s|-I/usr/local/include||g" Makefile
   '';
 
diff --git a/pkgs/applications/networking/qv2ray/default.nix b/pkgs/applications/networking/qv2ray/default.nix
index 62327a8e9a89..cd308ce477a6 100644
--- a/pkgs/applications/networking/qv2ray/default.nix
+++ b/pkgs/applications/networking/qv2ray/default.nix
@@ -29,7 +29,7 @@ mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  patchPhase = lib.optionals stdenv.isDarwin ''
+  postPatch = lib.optionals stdenv.isDarwin ''
     substituteInPlace cmake/platforms/macos.cmake \
       --replace \''${QV2RAY_QtX_DIR}/../../../bin/macdeployqt macdeployqt
   '';
diff --git a/pkgs/applications/office/paperwork/openpaperwork-core.nix b/pkgs/applications/office/paperwork/openpaperwork-core.nix
index 8f08b56d4d5b..8a1a27034871 100644
--- a/pkgs/applications/office/paperwork/openpaperwork-core.nix
+++ b/pkgs/applications/office/paperwork/openpaperwork-core.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   # Python 2.x is not supported.
   disabled = !isPy3k && !isPyPy;
 
-  patchPhase = ''
+  postPatch = ''
     echo 'version = "${version}"' > src/openpaperwork_core/_version.py
     chmod a+w -R ..
     patchShebangs ../tools
diff --git a/pkgs/applications/office/paperwork/openpaperwork-gtk.nix b/pkgs/applications/office/paperwork/openpaperwork-gtk.nix
index f1eb43dbdbc8..6105650fb3a9 100644
--- a/pkgs/applications/office/paperwork/openpaperwork-gtk.nix
+++ b/pkgs/applications/office/paperwork/openpaperwork-gtk.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   # Python 2.x is not supported.
   disabled = !isPy3k && !isPyPy;
 
-  patchPhase = ''
+  postPatch = ''
     echo 'version = "${version}"' > src/openpaperwork_gtk/_version.py
     chmod a+w -R ..
     patchShebangs ../tools
diff --git a/pkgs/applications/office/paperwork/paperwork-backend.nix b/pkgs/applications/office/paperwork/paperwork-backend.nix
index ad5e5a3b6d42..9f50eb38a8e8 100644
--- a/pkgs/applications/office/paperwork/paperwork-backend.nix
+++ b/pkgs/applications/office/paperwork/paperwork-backend.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   # Python 2.x is not supported.
   disabled = !isPy3k && !isPyPy;
 
-  patchPhase = ''
+  postPatch = ''
     echo 'version = "${version}"' > src/paperwork_backend/_version.py
     chmod a+w -R ..
     patchShebangs ../tools
diff --git a/pkgs/applications/office/paperwork/paperwork-shell.nix b/pkgs/applications/office/paperwork/paperwork-shell.nix
index 7e633f54f9e1..a810187afca3 100644
--- a/pkgs/applications/office/paperwork/paperwork-shell.nix
+++ b/pkgs/applications/office/paperwork/paperwork-shell.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   # Python 2.x is not supported.
   disabled = !isPy3k && !isPyPy;
 
-  patchPhase = ''
+  postPatch = ''
     echo 'version = "${version}"' > src/paperwork_shell/_version.py
     chmod a+w -R ..
     patchShebangs ../tools
diff --git a/pkgs/applications/office/qnotero/default.nix b/pkgs/applications/office/qnotero/default.nix
index 92d2bba77705..dba861ba9f64 100644
--- a/pkgs/applications/office/qnotero/default.nix
+++ b/pkgs/applications/office/qnotero/default.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonPackage rec {
 
   propagatedBuildInputs = [ python3Packages.pyqt5 wrapQtAppsHook ];
 
-  patchPhase = ''
+  postPatch = ''
       substituteInPlace ./setup.py \
         --replace "/usr/share" "usr/share"
 
diff --git a/pkgs/applications/office/timeline/default.nix b/pkgs/applications/office/timeline/default.nix
index 7cf777ae13f1..64501ab7332f 100644
--- a/pkgs/applications/office/timeline/default.nix
+++ b/pkgs/applications/office/timeline/default.nix
@@ -43,7 +43,7 @@ python3.pkgs.buildPythonApplication rec {
   dontBuild = true;
   doCheck = false;
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "s|_ROOT =.*|_ROOT = \"$out/usr/share/timeline/\"|" source/timelinelib/config/paths.py
   '';
 
diff --git a/pkgs/applications/science/astronomy/astrolog/default.nix b/pkgs/applications/science/astronomy/astrolog/default.nix
index 26d0639ae67f..e8439dde66a5 100644
--- a/pkgs/applications/science/astronomy/astrolog/default.nix
+++ b/pkgs/applications/science/astronomy/astrolog/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     stripRoot = false;
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "s:~/astrolog:$out/astrolog:g" astrolog.h
     substituteInPlace Makefile --replace cc "$CC" --replace strip "$STRIP"
   '';
diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
index 12bbfa09c251..012a35a84737 100644
--- a/pkgs/applications/science/biology/kent/default.nix
+++ b/pkgs/applications/science/biology/kent/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libpng libuuid zlib bzip2 xz openssl curl libmysqlclient ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./src/checkUmask.sh \
       --replace "/bin/bash" "${bash}/bin/bash"
 
diff --git a/pkgs/applications/science/biology/seaview/default.nix b/pkgs/applications/science/biology/seaview/default.nix
index 9cfa7cb933b0..00838443c201 100644
--- a/pkgs/applications/science/biology/seaview/default.nix
+++ b/pkgs/applications/science/biology/seaview/default.nix
@@ -11,7 +11,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ fltk libjpeg ];
 
-  patchPhase = "sed -i 's#PATH=/bin:/usr/bin rm#'${coreutils}/bin/rm'#' seaview.cxx";
+  postPatch = ''
+    sed -i 's#PATH=/bin:/usr/bin rm#'${coreutils}/bin/rm'#' seaview.cxx
+  '';
+
   installPhase = "mkdir -p $out/bin; cp seaview $out/bin";
 
   meta = with lib; {
diff --git a/pkgs/applications/science/chemistry/jmol/default.nix b/pkgs/applications/science/chemistry/jmol/default.nix
index ba93e174e405..12c7cf809739 100644
--- a/pkgs/applications/science/chemistry/jmol/default.nix
+++ b/pkgs/applications/science/chemistry/jmol/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-9bcOwORHLZfn95RFur4JdP3Djpq8K8utnWIsniqKAI4=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e "4s:.*:command=${jre}/bin/java:" -e "10s:.*:jarpath=$out/share/jmol/Jmol.jar:" -e "11,21d" jmol
   '';
 
diff --git a/pkgs/applications/science/electronics/tkgate/1.x.nix b/pkgs/applications/science/electronics/tkgate/1.x.nix
index f8741cd8d180..5f0fb9b00996 100644
--- a/pkgs/applications/science/electronics/tkgate/1.x.nix
+++ b/pkgs/applications/science/electronics/tkgate/1.x.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ tcl tk libX11 xorgproto ];
   dontUseImakeConfigure = true;
 
-  patchPhase = ''
+  postPatch = ''
     sed -i config.h \
       -e 's|.*#define.*TKGATE_TCLTK_VERSIONS.*|#define TKGATE_TCLTK_VERSIONS "${tcl.release}"|' \
       -e 's|.*#define.*TKGATE_INCDIRS.*|#define TKGATE_INCDIRS "${tcl}/include ${tk}/include ${libiconvInc} ${libX11.dev}/include"|' \
diff --git a/pkgs/applications/science/logic/cryptoverif/default.nix b/pkgs/applications/science/logic/cryptoverif/default.nix
index 195dd98aa3b4..66009c1e4ad6 100644
--- a/pkgs/applications/science/logic/cryptoverif/default.nix
+++ b/pkgs/applications/science/logic/cryptoverif/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   /* Fix up the frontend to load the 'default' cryptoverif library
   ** from under $out/libexec. By default, it expects to find the files
   ** in $CWD which doesn't work. */
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./src/syntax.ml \
       --replace \"default\" \"$out/libexec/default\"
   '';
diff --git a/pkgs/applications/science/logic/mcy/default.nix b/pkgs/applications/science/logic/mcy/default.nix
index dc1094f3e27d..38b57a005d11 100644
--- a/pkgs/applications/science/logic/mcy/default.nix
+++ b/pkgs/applications/science/logic/mcy/default.nix
@@ -17,7 +17,8 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [ python ];
-  patchPhase = ''
+
+  postPatch = ''
     chmod +x scripts/create_mutated.sh
     patchShebangs .
 
diff --git a/pkgs/applications/science/logic/metis-prover/default.nix b/pkgs/applications/science/logic/metis-prover/default.nix
index e30a897e5659..0d19f32db6c6 100644
--- a/pkgs/applications/science/logic/metis-prover/default.nix
+++ b/pkgs/applications/science/logic/metis-prover/default.nix
@@ -14,7 +14,9 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ perl ];
   buildInputs = [ mlton ];
 
-  patchPhase = "patchShebangs .";
+  postPatch = ''
+    patchShebangs .
+  '';
 
   buildPhase = "make mlton";
 
diff --git a/pkgs/applications/science/logic/symbiyosys/default.nix b/pkgs/applications/science/logic/symbiyosys/default.nix
index ffc61ed1d03b..b80063f8caf4 100644
--- a/pkgs/applications/science/logic/symbiyosys/default.nix
+++ b/pkgs/applications/science/logic/symbiyosys/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [ ];
-  patchPhase = ''
+  postPatch = ''
     patchShebangs .
 
     # Fix up Yosys imports
diff --git a/pkgs/applications/science/math/LiE/default.nix b/pkgs/applications/science/math/LiE/default.nix
index 9b16fc1d67f6..d40eb19b35f8 100644
--- a/pkgs/applications/science/math/LiE/default.nix
+++ b/pkgs/applications/science/math/LiE/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ bison readline ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace make_lie \
       --replace \`/bin/pwd\` $out
   '';
diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index ddc950b30664..0818c3ee8945 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   unpackPhase = "cp $src $name";
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's|/usr/bin/tr"|tr"         |' $name
   '';
 
diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
index 1c0152b7bfc7..84010d809c7f 100644
--- a/pkgs/applications/science/math/hmetis/default.nix
+++ b/pkgs/applications/science/math/hmetis/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   binaryFiles = "hmetis khmetis shmetis";
 
-  patchPhase = ''
+  postPatch = ''
     for binaryfile in $binaryFiles; do
       patchelf \
         --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 \
diff --git a/pkgs/applications/science/math/palp/default.nix b/pkgs/applications/science/math/palp/default.nix
index ffe17bc3dec2..5f868019014d 100644
--- a/pkgs/applications/science/math/palp/default.nix
+++ b/pkgs/applications/science/math/palp/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     "format"
   ];
 
-  patchPhase = lib.optionalString stdenv.isDarwin ''
+  postPatch = lib.optionalString stdenv.isDarwin ''
     substituteInPlace GNUmakefile --replace gcc cc
   '';
 
diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
index c1ada27d581e..7d0acec775b5 100644
--- a/pkgs/applications/science/math/singular/default.nix
+++ b/pkgs/applications/science/math/singular/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     "--enable-gfanlib"
   ];
 
-  prePatch = ''
+  postPatch = ''
     # don't let the tests depend on `hostname`
     substituteInPlace Tst/regress.cmd --replace 'mysystem_catch("hostname")' 'nix_test_runner'
 
diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
index 4243502e7fe9..7ebf880650d7 100644
--- a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
+++ b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
@@ -12,7 +12,7 @@ mkDerivation rec {
     sha256 = "0mird4k88ml6y61hky2jynrjmnxl849fvhsr5jfdlnv0i7r5vwi5";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e '/qmltermwidget/d' cool-retro-term.pro
   '';
 
diff --git a/pkgs/applications/version-management/git-and-tools/darcs-to-git/default.nix b/pkgs/applications/version-management/git-and-tools/darcs-to-git/default.nix
index 895e4610f4fc..2c7f1d480e92 100644
--- a/pkgs/applications/version-management/git-and-tools/darcs-to-git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/darcs-to-git/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     sha256 = "sha256-UQI3av+0zj1SNwEonwuk5n2RjZN3+tSJFJuFCjrorFM=";
   };
 
-  patchPhase = let
+  postPatch = let
     matchExecution = ''(\<(output_of|system|run)\([^"%]*("|%w\()|^[^"`]*`)'';
   in ''
     sed -r -i \
diff --git a/pkgs/applications/version-management/sparkleshare/default.nix b/pkgs/applications/version-management/sparkleshare/default.nix
index da6bb386535c..e2de692427a9 100644
--- a/pkgs/applications/version-management/sparkleshare/default.nix
+++ b/pkgs/applications/version-management/sparkleshare/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     webkit2-sharp
   ];
 
-  patchPhase = ''
+  postPatch = ''
     # Nix will manage the icon cache.
     echo '#!/bin/sh' >scripts/post-install.sh
   '';
diff --git a/pkgs/applications/version-management/tkrev/default.nix b/pkgs/applications/version-management/tkrev/default.nix
index 66c1aa4d0e12..e94f83473ab3 100644
--- a/pkgs/applications/version-management/tkrev/default.nix
+++ b/pkgs/applications/version-management/tkrev/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ tcl tk ];
 
-  patchPhase = ''
+  postPatch = ''
     for file in tkrev/tkrev.tcl tkdiff/tkdiff; do
         substituteInPlace "$file" \
             --replace "exec wish" "exec ${tk}/bin/wish"
diff --git a/pkgs/applications/video/dvd-slideshow/default.nix b/pkgs/applications/video/dvd-slideshow/default.nix
index 165cb4ab4d63..45e8ec5a7b6b 100644
--- a/pkgs/applications/video/dvd-slideshow/default.nix
+++ b/pkgs/applications/video/dvd-slideshow/default.nix
@@ -36,7 +36,7 @@ in stdenv.mkDerivation rec {
     sha256 = "17c09aqvippiji2sd0pcxjg3nb1mnh9k5nia4gn5lhcvngjcp1q5";
   };
 
-  patchPhase = ''
+  postPatch = ''
     # fix upstream typos
     substituteInPlace dvd-slideshow \
       --replace "version='0.8.4-1'" "version='0.8.4-2'" \
diff --git a/pkgs/applications/video/qstopmotion/default.nix b/pkgs/applications/video/qstopmotion/default.nix
index 469ba5b8eaa6..06f18ebb29d2 100644
--- a/pkgs/applications/video/qstopmotion/default.nix
+++ b/pkgs/applications/video/qstopmotion/default.nix
@@ -56,7 +56,7 @@ mkDerivation rec {
     libv4l
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace "find_package(Qt5 REQUIRED COMPONENTS Core Widgets Xml" \
                 "find_package(Qt5 REQUIRED COMPONENTS Core Widgets Xml Multimedia"
diff --git a/pkgs/applications/window-managers/dzen2/default.nix b/pkgs/applications/window-managers/dzen2/default.nix
index df7521cd2c41..d42f951a8306 100644
--- a/pkgs/applications/window-managers/dzen2/default.nix
+++ b/pkgs/applications/window-managers/dzen2/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "d4f7943cd39dc23fd825eb684b49dc3484860fa8443d30b06ee38af72a53b556";
   };
 
-  patchPhase = ''
+  postPatch = ''
     CFLAGS=" -Wall -Os ''${INCS} -DVERSION=\"''${VERSION}\" -DDZEN_XINERAMA -DDZEN_XPM -DDZEN_XFT `pkg-config --cflags xft`"
     LIBS=" -L/usr/lib -lc -lXft -lXpm -lXinerama -lX11"
     echo "CFLAGS=$CFLAGS" >>config.mk
diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
index 8b11e5d504ae..b481af5e0bcc 100644
--- a/pkgs/data/fonts/google-fonts/default.nix
+++ b/pkgs/data/fonts/google-fonts/default.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation {
     sha256 = "sha256-IFkKwRRyZeOXD8/9n8UDrruUKK6oQK4BD9wYN2dmSAc=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     # These directories need to be removed because they contain
     # older or duplicate versions of fonts also present in other
     # directories. This causes non-determinism in the install since
diff --git a/pkgs/data/fonts/ricty/default.nix b/pkgs/data/fonts/ricty/default.nix
index 6bdd331c72c4..84879bfcc06c 100644
--- a/pkgs/data/fonts/ricty/default.nix
+++ b/pkgs/data/fonts/ricty/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     install -m 0770 $src ricty_generator.sh
   '';
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's/fonts_directories=".*"/fonts_directories="$inconsolata $migu"/' ricty_generator.sh
   '';
 
diff --git a/pkgs/development/compilers/bigloo/default.nix b/pkgs/development/compilers/bigloo/default.nix
index 03cf8f206fc1..8d1158439783 100644
--- a/pkgs/development/compilers/bigloo/default.nix
+++ b/pkgs/development/compilers/bigloo/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     '' export CXXCPP="$CXX -E"
     '';
 
-  patchPhase = ''
+  postPatch = ''
     # Fix absolute paths.
     sed -e 's=/bin/mv=mv=g' -e 's=/bin/rm=rm=g'			\
         -e 's=/tmp=$TMPDIR=g' -i autoconf/*		\
diff --git a/pkgs/development/compilers/chez/default.nix b/pkgs/development/compilers/chez/default.nix
index 67fa1efd2a67..ffe9e0aebaa6 100644
--- a/pkgs/development/compilers/chez/default.nix
+++ b/pkgs/development/compilers/chez/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   ** paths in some helper scripts, otherwise the build will fail on
   ** NixOS or in any chroot build.
   */
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./configure \
       --replace "git submodule init && git submodule update || exit 1" "true"
 
diff --git a/pkgs/development/compilers/gprolog/default.nix b/pkgs/development/compilers/gprolog/default.nix
index 6868ca9f8d8f..85ea240e2ba7 100644
--- a/pkgs/development/compilers/gprolog/default.nix
+++ b/pkgs/development/compilers/gprolog/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = lib.optional stdenv.isi686 "pic";
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e "s|/tmp/make.log|$TMPDIR/make.log|g" src/Pl2Wam/check_boot
   '';
 
diff --git a/pkgs/development/compilers/mercury/default.nix b/pkgs/development/compilers/mercury/default.nix
index ef1468ac1ed9..192867362b62 100644
--- a/pkgs/development/compilers/mercury/default.nix
+++ b/pkgs/development/compilers/mercury/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ gcc flex bison texinfo jdk erlang readline ];
 
-  patchPhase = ''
+  postPatch = ''
     # Fix calls to programs in /bin
     for p in uname pwd ; do
       for f in $(egrep -lr /bin/$p *) ; do
diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
index 078f3e7cce50..d8ce27b03a40 100644
--- a/pkgs/development/compilers/nextpnr/default.nix
+++ b/pkgs/development/compilers/nextpnr/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     ++ (lib.optional (enableGui && stdenv.isDarwin)
         "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks");
 
-  patchPhase = with builtins; ''
+  postPatch = with builtins; ''
     # use PyPy for icestorm if enabled
     substituteInPlace ./ice40/CMakeLists.txt \
       --replace ''\'''${PYTHON_EXECUTABLE}' '${icestorm.pythonInterp}'
diff --git a/pkgs/development/compilers/shaderc/default.nix b/pkgs/development/compilers/shaderc/default.nix
index ae9d0f8810e6..5fa10b00a6da 100644
--- a/pkgs/development/compilers/shaderc/default.nix
+++ b/pkgs/development/compilers/shaderc/default.nix
@@ -36,7 +36,7 @@ in stdenv.mkDerivation rec {
     sha256 = "sha256-RfSMzrGVtdXbr/mjSrHoN447e3vMQfJbesQMvLOARBs=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     cp -r --no-preserve=mode ${glslang} third_party/glslang
     cp -r --no-preserve=mode ${spirv-tools} third_party/spirv-tools
     ln -s ${spirv-headers} third_party/spirv-tools/external/spirv-headers
diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
index 7f1311579892..ee5f8a41c1aa 100644
--- a/pkgs/development/compilers/smlnj/default.nix
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -47,7 +47,7 @@ in stdenv.mkDerivation {
 
   inherit sources;
 
-  patchPhase = ''
+  postPatch = ''
     sed -i '/PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
     echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
     patch --verbose config/_heap2exec ${./heap2exec.diff}
diff --git a/pkgs/development/embedded/fpga/icestorm/default.nix b/pkgs/development/embedded/fpga/icestorm/default.nix
index b660571eb3e5..6e8e1186ef33 100644
--- a/pkgs/development/embedded/fpga/icestorm/default.nix
+++ b/pkgs/development/embedded/fpga/icestorm/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   #
   # also, fix up the path to the chosen Python interpreter. for pypy-compatible
   # platforms, it offers significant performance improvements.
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./icebox/icebox_vlog.py \
       --replace /usr/local/share "$out/share"
 
diff --git a/pkgs/development/interpreters/gnu-apl/default.nix b/pkgs/development/interpreters/gnu-apl/default.nix
index 3bcada9aa8f0..2e0a957e4d38 100644
--- a/pkgs/development/interpreters/gnu-apl/default.nix
+++ b/pkgs/development/interpreters/gnu-apl/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     "-Wno-error=misleading-indentation"
    ]) ++ optional stdenv.cc.isClang "-Wno-error=null-dereference");
 
-  patchPhase = lib.optionalString stdenv.isDarwin ''
+  postPatch = lib.optionalString stdenv.isDarwin ''
     substituteInPlace src/LApack.cc --replace "malloc.h" "malloc/malloc.h"
   '';
 
diff --git a/pkgs/development/interpreters/picolisp/default.nix b/pkgs/development/interpreters/picolisp/default.nix
index 9df5d1f8d509..c2180424a13f 100644
--- a/pkgs/development/interpreters/picolisp/default.nix
+++ b/pkgs/development/interpreters/picolisp/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   };
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [openssl] ++ optional stdenv.is64bit jdk;
-  patchPhase = ''
+  postPatch = ''
     sed -i "s/which java/command -v java/g" mkAsm
 
     ${optionalString stdenv.isAarch32 ''
diff --git a/pkgs/development/interpreters/tinyscheme/default.nix b/pkgs/development/interpreters/tinyscheme/default.nix
index 5c7ed9d27ead..0fc202dc759e 100644
--- a/pkgs/development/interpreters/tinyscheme/default.nix
+++ b/pkgs/development/interpreters/tinyscheme/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-F7Cxv/0i89SdWDPiKhILM5A50s/aC0bW/FHdLwG0B60=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace scheme.c --replace "init.scm" "$out/lib/init.scm"
   '';
 
diff --git a/pkgs/development/libraries/SDL_gpu/default.nix b/pkgs/development/libraries/SDL_gpu/default.nix
index dc52e6afeea7..0d7714399752 100644
--- a/pkgs/development/libraries/SDL_gpu/default.nix
+++ b/pkgs/development/libraries/SDL_gpu/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
     "-DSDL_gpu_BUILD_TESTS=OFF"
   ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -ie '210s#''${OUTPUT_DIR}/lib#''${CMAKE_INSTALL_LIBDIR}#' src/CMakeLists.txt
     sed -ie '213s#''${OUTPUT_DIR}/lib#''${CMAKE_INSTALL_LIBDIR}#' src/CMakeLists.txt
   '';
diff --git a/pkgs/development/libraries/acl/default.nix b/pkgs/development/libraries/acl/default.nix
index 1ac577e19cdb..dd9b93e73f45 100644
--- a/pkgs/development/libraries/acl/default.nix
+++ b/pkgs/development/libraries/acl/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   # Upstream use C++-style comments in C code. Remove them.
   # This comment breaks compilation if too strict gcc flags are used.
-  patchPhase = ''
+  postPatch = ''
     echo "Removing C++-style comments from include/acl.h"
     sed -e '/^\/\//d' -i include/acl.h
 
diff --git a/pkgs/development/libraries/audio/zita-convolver/default.nix b/pkgs/development/libraries/audio/zita-convolver/default.nix
index 3b77bf549ca6..6007f0342428 100644
--- a/pkgs/development/libraries/audio/zita-convolver/default.nix
+++ b/pkgs/development/libraries/audio/zita-convolver/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ fftwFloat ];
 
-  patchPhase = ''
+  postPatch = ''
     cd source
     sed -e "s@ldconfig@@" -i Makefile
   '';
diff --git a/pkgs/development/libraries/bash/bash-preexec/default.nix b/pkgs/development/libraries/bash/bash-preexec/default.nix
index fcdf5619047b..0baec39b4934 100644
--- a/pkgs/development/libraries/bash/bash-preexec/default.nix
+++ b/pkgs/development/libraries/bash/bash-preexec/default.nix
@@ -18,7 +18,7 @@ in stdenvNoCC.mkDerivation {
   doCheck = true;
   dontBuild = true;
 
-  patchPhase = ''
+  postPatch = ''
     # Needed since the tests expect that HISTCONTROL is set.
     sed -i '/setup()/a HISTCONTROL=""' test/bash-preexec.bats
 
diff --git a/pkgs/development/libraries/ctpp2/default.nix b/pkgs/development/libraries/ctpp2/default.nix
index c8bc708a2aa9..9551cdc55f3b 100644
--- a/pkgs/development/libraries/ctpp2/default.nix
+++ b/pkgs/development/libraries/ctpp2/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  patchPhase = ''
+  postPatch = ''
     # include <unistd.h> to fix undefined getcwd
     sed -ie 's/<stdlib.h>/<stdlib.h>\n#include <unistd.h>/' src/CTPP2FileSourceLoader.cpp
   '';
diff --git a/pkgs/development/libraries/dclxvi/default.nix b/pkgs/development/libraries/dclxvi/default.nix
index ac2664a1c9f9..9ea2550cf717 100644
--- a/pkgs/development/libraries/dclxvi/default.nix
+++ b/pkgs/development/libraries/dclxvi/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
 
   buildFlags = [ "libdclxvipairing.so" ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace "gcc" "cc"
   '' + lib.optionalString stdenv.isDarwin ''
diff --git a/pkgs/development/libraries/freenect/default.nix b/pkgs/development/libraries/freenect/default.nix
index 59b161384045..0083c902ae4f 100644
--- a/pkgs/development/libraries/freenect/default.nix
+++ b/pkgs/development/libraries/freenect/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
 
   # see https://aur.archlinux.org/cgit/aur.git/commit/PKGBUILD?h=libfreenect&id=0d17db49ba64bcb9e3a4eed61cf55c9a5ceb97f1
-  patchPhase = lib.concatMapStrings (x: ''
+  postPatch = lib.concatMapStrings (x: ''
     substituteInPlace ${x} --replace "{GLUT_LIBRARY}" "{GLUT_LIBRARIES}"
   '') [ "examples/CMakeLists.txt" "wrappers/cpp/CMakeLists.txt" ];
 
diff --git a/pkgs/development/libraries/geis/default.nix b/pkgs/development/libraries/geis/default.nix
index 1c1d4cfe507b..a554b6d4bb93 100644
--- a/pkgs/development/libraries/geis/default.nix
+++ b/pkgs/development/libraries/geis/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     gtk3 libX11 libXext libXi libXtst pango python3Packages.python xorgserver
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace python/geis/geis_v2.py --replace \
       "ctypes.util.find_library(\"geis\")" "'$out/lib/libgeis.so'"
   '';
diff --git a/pkgs/development/libraries/ggz_base_libs/default.nix b/pkgs/development/libraries/ggz_base_libs/default.nix
index 687b74fdb3ad..64e6979702cd 100644
--- a/pkgs/development/libraries/ggz_base_libs/default.nix
+++ b/pkgs/development/libraries/ggz_base_libs/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ intltool openssl expat libgcrypt ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace configure \
       --replace "/usr/local/ssl/include" "${openssl.dev}/include" \
       --replace "/usr/local/ssl/lib" "${lib.getLib openssl}/lib"
diff --git a/pkgs/development/libraries/glew/1.10.nix b/pkgs/development/libraries/glew/1.10.nix
index ab2e740cd864..445c94bef0db 100644
--- a/pkgs/development/libraries/glew/1.10.nix
+++ b/pkgs/development/libraries/glew/1.10.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   buildInputs = if stdenv.isDarwin then [ AGL ] else [ xlibsWrapper libXmu libXi ];
   propagatedBuildInputs = if stdenv.isDarwin then [ OpenGL ] else [ libGLU ]; # GL/glew.h includes GL/glu.h
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's|lib64|lib|' config/Makefile.linux
     ${optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     sed -i -e 's/\(INSTALL.*\)-s/\1/' Makefile
diff --git a/pkgs/development/libraries/gsettings-qt/default.nix b/pkgs/development/libraries/gsettings-qt/default.nix
index ed979c02c868..907d9c36504f 100644
--- a/pkgs/development/libraries/gsettings-qt/default.nix
+++ b/pkgs/development/libraries/gsettings-qt/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     qtdeclarative
   ];
 
-  patchPhase = ''
+  postPatch = ''
     # force ordered build of subdirs
     sed -i -e "\$aCONFIG += ordered" gsettings-qt.pro
 
diff --git a/pkgs/development/libraries/gsm/default.nix b/pkgs/development/libraries/gsm/default.nix
index f70a748a20e7..5bf19721ad99 100644
--- a/pkgs/development/libraries/gsm/default.nix
+++ b/pkgs/development/libraries/gsm/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     sha256 = "1xkha9ss5g5qnfaybi8il0mcvp8knwg9plgh8404vh58d0pna0s9";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace "= gcc " "?= gcc "
     # Fix include directory
diff --git a/pkgs/development/libraries/hawknl/default.nix b/pkgs/development/libraries/hawknl/default.nix
index 6d60d62fcce7..215f74b3b638 100644
--- a/pkgs/development/libraries/hawknl/default.nix
+++ b/pkgs/development/libraries/hawknl/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   makefile = "makefile.linux";
 
-  patchPhase = ''
+  postPatch = ''
     sed -i s/soname,NL/soname,libNL/ src/makefile.linux
   '';
 
diff --git a/pkgs/development/libraries/incrtcl/default.nix b/pkgs/development/libraries/incrtcl/default.nix
index 0a57b3c26fff..7e4c2873fd0a 100644
--- a/pkgs/development/libraries/incrtcl/default.nix
+++ b/pkgs/development/libraries/incrtcl/default.nix
@@ -11,7 +11,7 @@ tcl.mkTclDerivation rec {
 
   enableParallelBuilding = true;
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace configure --replace "\''${TCL_SRC_DIR}/generic" "${tcl}/include"
   '';
 
diff --git a/pkgs/development/libraries/iso-codes/default.nix b/pkgs/development/libraries/iso-codes/default.nix
index 1b4396bfee07..6361dffc4226 100644
--- a/pkgs/development/libraries/iso-codes/default.nix
+++ b/pkgs/development/libraries/iso-codes/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "02lq602ghws423w04jsyjr92p0nmrfp59n1m5hbbi1c6fhxryghc";
   };
 
-  patchPhase = ''
+  postPatch = ''
     for i in `find . -name \*.py`
     do
         sed -i -e "s|#!/usr/bin/env python|#!${python3}/bin/python|" $i
diff --git a/pkgs/development/libraries/levmar/default.nix b/pkgs/development/libraries/levmar/default.nix
index f1ba199fc8e0..45cc706b31c5 100644
--- a/pkgs/development/libraries/levmar/default.nix
+++ b/pkgs/development/libraries/levmar/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "1mxsjip9x782z6qa6k5781wjwpvj5aczrn782m9yspa7lhgfzx1v";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace levmar.h --replace "define HAVE_LAPACK" "undef HAVE_LAPACK"
     sed -i 's/LAPACKLIBS=.*/LAPACKLIBS=/' Makefile
     substituteInPlace Makefile --replace "gcc" "${stdenv.cc.targetPrefix}cc"
diff --git a/pkgs/development/libraries/libcec/default.nix b/pkgs/development/libraries/libcec/default.nix
index 039d3af37605..db893ed7af57 100644
--- a/pkgs/development/libraries/libcec/default.nix
+++ b/pkgs/development/libraries/libcec/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [ "-DBUILD_SHARED_LIBS=1" ];
 
   # Fix dlopen path
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace include/cecloader.h --replace "libcec.so" "$out/lib/libcec.so"
   '';
 
diff --git a/pkgs/development/libraries/libclthreads/default.nix b/pkgs/development/libraries/libclthreads/default.nix
index e4548420a057..41d689e74b60 100644
--- a/pkgs/development/libraries/libclthreads/default.nix
+++ b/pkgs/development/libraries/libclthreads/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0cbs1w89q8wfjrrhvxf6xk0y02nkjl5hd0yb692c8ma01i6b2nf6";
   };
 
-  patchPhase = ''
+  postPatch = ''
     cd source
     # don't run ldconfig:
     sed -e "/ldconfig/d" -i ./Makefile
diff --git a/pkgs/development/libraries/libclxclient/default.nix b/pkgs/development/libraries/libclxclient/default.nix
index 0d39a5e55b26..7824ecbd90a3 100644
--- a/pkgs/development/libraries/libclxclient/default.nix
+++ b/pkgs/development/libraries/libclxclient/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = "-I${xorg.xorgproto}/include -I${libXft.dev}/include";
 
-  patchPhase = ''
+  postPatch = ''
     cd source
     # use pkg-config instead of pkgcon:
     sed -e 's/pkgconf/pkg-config/g' -i ./Makefile
diff --git a/pkgs/development/libraries/libftdi/default.nix b/pkgs/development/libraries/libftdi/default.nix
index 68801883df9d..ef5b6828e48f 100644
--- a/pkgs/development/libraries/libftdi/default.nix
+++ b/pkgs/development/libraries/libftdi/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   # allow async mode. from ubuntu. see:
   #   https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/libftdi/trusty/view/head:/debian/patches/04_async_mode.diff
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./src/ftdi.c \
       --replace "ifdef USB_CLASS_PTP" "if 0"
   '';
diff --git a/pkgs/development/libraries/libhdhomerun/default.nix b/pkgs/development/libraries/libhdhomerun/default.nix
index 0c84cb7e0b18..7772a9787e16 100644
--- a/pkgs/development/libraries/libhdhomerun/default.nix
+++ b/pkgs/development/libraries/libhdhomerun/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-HlT/78LUiTkRUB2jHmYrnQY+bBiv4stcZlMyUnelSpc=";
   };
 
-  patchPhase = lib.optionalString stdenv.isDarwin ''
+  postPatch = lib.optionalString stdenv.isDarwin ''
     substituteInPlace Makefile --replace "gcc" "cc"
     substituteInPlace Makefile --replace "-arch i386" ""
   '';
diff --git a/pkgs/development/libraries/libndctl/default.nix b/pkgs/development/libraries/libndctl/default.nix
index 6e82191e7558..3ebd2515f6af 100644
--- a/pkgs/development/libraries/libndctl/default.nix
+++ b/pkgs/development/libraries/libndctl/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
       "--disable-asciidoctor" # depends on ruby 2.7, use asciidoc instead
     ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs test
 
     substituteInPlace git-version --replace /bin/bash ${stdenv.shell}
diff --git a/pkgs/development/libraries/libpseudo/default.nix b/pkgs/development/libraries/libpseudo/default.nix
index 58931a816188..db56b11d0e4d 100644
--- a/pkgs/development/libraries/libpseudo/default.nix
+++ b/pkgs/development/libraries/libpseudo/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "0d3pw0m3frycr3x5kzqcaj4r2qh43iv6b0fpd6l4yk0aa4a9560n";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e s@/usr/local@$out@ -e /ldconfig/d Makefile
   '';
 
diff --git a/pkgs/development/libraries/libqalculate/default.nix b/pkgs/development/libraries/libqalculate/default.nix
index da3bc925c820..4a678cc37802 100644
--- a/pkgs/development/libraries/libqalculate/default.nix
+++ b/pkgs/development/libraries/libqalculate/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     intltoolize -f
   '';
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace libqalculate/Calculator-plot.cc \
       --replace 'commandline = "gnuplot"' 'commandline = "${gnuplot}/bin/gnuplot"' \
       --replace '"gnuplot - ' '"${gnuplot}/bin/gnuplot - '
diff --git a/pkgs/development/libraries/librseq/default.nix b/pkgs/development/libraries/librseq/default.nix
index 890c0dd25ff2..a0c8672b292f 100644
--- a/pkgs/development/libraries/librseq/default.nix
+++ b/pkgs/development/libraries/librseq/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   separateDebugInfo = true;
   enableParallelBuilding = true;
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs tests
   '';
 
diff --git a/pkgs/development/libraries/libseccomp/default.nix b/pkgs/development/libraries/libseccomp/default.nix
index 7cea80696a92..36f69e02ea67 100644
--- a/pkgs/development/libraries/libseccomp/default.nix
+++ b/pkgs/development/libraries/libseccomp/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ gperf ];
   buildInputs = [ getopt ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs .
   '';
 
diff --git a/pkgs/development/libraries/libvterm/default.nix b/pkgs/development/libraries/libvterm/default.nix
index 066dcb4f34f4..f8dc60b16b0e 100644
--- a/pkgs/development/libraries/libvterm/default.nix
+++ b/pkgs/development/libraries/libvterm/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "10gaqygmmwp0cwk3j8qflri5caf8vl3f7pwfl2svw5whv8wkn0k2";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e s@/usr@$out@ -e /ldconfig/d Makefile
   '';
 
diff --git a/pkgs/development/libraries/libx86emu/default.nix b/pkgs/development/libraries/libx86emu/default.nix
index c4df61bd22bb..94fda4720b25 100644
--- a/pkgs/development/libraries/libx86emu/default.nix
+++ b/pkgs/development/libraries/libx86emu/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ perl ];
 
   postUnpack = "rm $sourceRoot/git2log";
-  patchPhase = ''
+  postPatch = ''
     # VERSION is usually generated using Git
     echo "${version}" > VERSION
     substituteInPlace Makefile --replace "/usr" "/"
diff --git a/pkgs/development/libraries/physfs/default.nix b/pkgs/development/libraries/physfs/default.nix
index faa338c94fcf..662b8a3b7772 100644
--- a/pkgs/development/libraries/physfs/default.nix
+++ b/pkgs/development/libraries/physfs/default.nix
@@ -16,7 +16,7 @@ let
     buildInputs = [ zlib ]
       ++ lib.optionals stdenv.isDarwin [ Foundation Carbon ];
 
-    patchPhase = ''
+    postPatch = ''
       sed s,-Werror,, -i CMakeLists.txt
     '';
 
diff --git a/pkgs/development/libraries/pmdk/default.nix b/pkgs/development/libraries/pmdk/default.nix
index 1f02bfa0dab3..5784f75a9b72 100644
--- a/pkgs/development/libraries/pmdk/default.nix
+++ b/pkgs/development/libraries/pmdk/default.nix
@@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "lib" "dev" "man" ];
 
-  patchPhase = "patchShebangs utils";
+  postPatch = ''
+    patchShebangs utils
+  '';
 
   NIX_CFLAGS_COMPILE = "-Wno-error";
 
diff --git a/pkgs/development/libraries/ptex/default.nix b/pkgs/development/libraries/ptex/default.nix
index 5d40ff183e77..e25a63d7f1c9 100644
--- a/pkgs/development/libraries/ptex/default.nix
+++ b/pkgs/development/libraries/ptex/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec
 
   # Can be removed in the next release
   # https://github.com/wdas/ptex/pull/42
-  patchPhase = ''
+  postPatch = ''
     echo v${version} >version
   '';
 
diff --git a/pkgs/development/libraries/qmlbox2d/default.nix b/pkgs/development/libraries/qmlbox2d/default.nix
index e1e69b9f10b4..f6f5ad5258b1 100644
--- a/pkgs/development/libraries/qmlbox2d/default.nix
+++ b/pkgs/development/libraries/qmlbox2d/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ qtdeclarative ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace box2d.pro \
       --replace '$$[QT_INSTALL_QML]' "/$qtQmlPrefix/"
     qmakeFlags="$qmakeFlags PREFIXSHORTCUT=$out"
diff --git a/pkgs/development/libraries/qt-mobility/default.nix b/pkgs/development/libraries/qt-mobility/default.nix
index 60c1d2754d70..43cdbe60629f 100644
--- a/pkgs/development/libraries/qt-mobility/default.nix
+++ b/pkgs/development/libraries/qt-mobility/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   # https://bugreports.qt-project.org/browse/QTMOBILITY-1085
   #  - features/mobility.prf (/tmp/nix-build-9kh12nhf9cyplfwiws96gz414v6wgl67-qt-mobility-1.2.0.drv-0/qt-mobility-opensource-src-1.2.0)
 
-  patchPhase = ''
+  postPatch = ''
     # required to make the configure script work
     substituteInPlace configure --replace "/bin/pwd" "${coreutils}/bin/pwd"
 
diff --git a/pkgs/development/libraries/rep-gtk/default.nix b/pkgs/development/libraries/rep-gtk/default.nix
index 433da05d088f..86eaa136439d 100644
--- a/pkgs/development/libraries/rep-gtk/default.nix
+++ b/pkgs/development/libraries/rep-gtk/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     librep
   ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -e 's|installdir=$(repexecdir)|installdir=$(libdir)/rep|g' -i Makefile.in
   '';
 
diff --git a/pkgs/development/libraries/webrtc-audio-processing/0.3.nix b/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
index c9fafdd27667..733295f785a8 100644
--- a/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
+++ b/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ ApplicationServices ]);
 
-  patchPhase = lib.optionalString stdenv.hostPlatform.isMusl ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
     substituteInPlace webrtc/base/checks.cc --replace 'defined(__UCLIBC__)' 1
   '';
 
diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
index 5a53564603d8..a131408e420e 100644
--- a/pkgs/development/libraries/webrtc-audio-processing/default.nix
+++ b/pkgs/development/libraries/webrtc-audio-processing/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     abseil-cpp_202111
   ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ ApplicationServices ]);
 
-  patchPhase = ''
+  postPatch = ''
     # this is just incorrect upstream
     # see https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/4
     substituteInPlace meson.build \
diff --git a/pkgs/development/libraries/wlroots/protocols.nix b/pkgs/development/libraries/wlroots/protocols.nix
index 7fd0e40d0754..8040ae004d9b 100644
--- a/pkgs/development/libraries/wlroots/protocols.nix
+++ b/pkgs/development/libraries/wlroots/protocols.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   checkInputs = [ wayland-scanner ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace wlr-protocols.pc.in \
       --replace '=''${pc_sysrootdir}' "=" \
       --replace '=@prefix@' "=$out"
diff --git a/pkgs/development/libraries/xavs/default.nix b/pkgs/development/libraries/xavs/default.nix
index 11d73a9decb7..f2a22521fbab 100644
--- a/pkgs/development/libraries/xavs/default.nix
+++ b/pkgs/development/libraries/xavs/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs configure
     patchShebangs config.sub
     patchShebangs version.sh
diff --git a/pkgs/development/misc/rpiboot/default.nix b/pkgs/development/misc/rpiboot/default.nix
index 35fb41d0a8da..b75bd996a5c7 100644
--- a/pkgs/development/misc/rpiboot/default.nix
+++ b/pkgs/development/misc/rpiboot/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ libusb1 ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "s@/usr/@$out/@g" main.c
   '';
 
diff --git a/pkgs/development/octave-modules/fits/default.nix b/pkgs/development/octave-modules/fits/default.nix
index 9d236cb9f1fa..0e8a1050bbcd 100644
--- a/pkgs/development/octave-modules/fits/default.nix
+++ b/pkgs/development/octave-modules/fits/default.nix
@@ -16,7 +16,7 @@ buildOctavePackage rec {
   };
 
   # Found here: https://build.opensuse.org/package/view_file/science/octave-forge-fits/octave-forge-fits.spec?expand=1
-  patchPhase = ''
+  postPatch = ''
     sed -i -s -e 's/D_NINT/octave::math::x_nint/g' src/*.cc
   '';
 
diff --git a/pkgs/development/octave-modules/level-set/default.nix b/pkgs/development/octave-modules/level-set/default.nix
index 3cce6f2cad55..71754e12c822 100644
--- a/pkgs/development/octave-modules/level-set/default.nix
+++ b/pkgs/development/octave-modules/level-set/default.nix
@@ -23,7 +23,7 @@ buildOctavePackage rec {
   # corrected to have a %s format specifier. However, logic_error() also
   # exists, (a simple regex also matches that), but logic_error() doesn't
   # require a format specifier. So, this regex was born to handle that...
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace build.sh --replace "level-set-0.3.1" "${pname}-${version}" \
                                --replace "\`pwd\`" '/build'
     sed -i -E 's#[^[:graph:]]error \(# error \(\"%s\", #g' src/*.cpp
diff --git a/pkgs/development/octave-modules/octclip/default.nix b/pkgs/development/octave-modules/octclip/default.nix
index 43bcfcd7d849..09023740aa35 100644
--- a/pkgs/development/octave-modules/octclip/default.nix
+++ b/pkgs/development/octave-modules/octclip/default.nix
@@ -15,7 +15,7 @@ buildOctavePackage rec {
   # The only compilation problem is that no formatting specifier was provided
   # for the error function. Because errorText is a string, I provide such a
   # formatting specifier.
-  patchPhase = ''
+  postPatch = ''
     sed -i s/"error(errorText)"/"error(\"%s\", errorText)"/g src/*.cc
   '';
 
diff --git a/pkgs/development/octave-modules/octproj/default.nix b/pkgs/development/octave-modules/octproj/default.nix
index 4bb2962ed6e1..7bbef91bf8f0 100644
--- a/pkgs/development/octave-modules/octproj/default.nix
+++ b/pkgs/development/octave-modules/octproj/default.nix
@@ -14,7 +14,7 @@ buildOctavePackage rec {
   };
 
   # The sed changes below allow for the package to be compiled.
-  patchPhase = ''
+  postPatch = ''
     sed -i s/"error(errorText)"/"error(\"%s\", errorText)"/g src/*.cc
     sed -i s/"warning(errorText)"/"warning(\"%s\", errorText)"/g src/*.cc
   '';
diff --git a/pkgs/development/octave-modules/quaternion/default.nix b/pkgs/development/octave-modules/quaternion/default.nix
index 4681b699684c..8d7ef0a74edd 100644
--- a/pkgs/development/octave-modules/quaternion/default.nix
+++ b/pkgs/development/octave-modules/quaternion/default.nix
@@ -14,7 +14,7 @@ buildOctavePackage rec {
 
   # Octave replaced many of the is_thing_type check function with isthing.
   # The patch changes the occurrences of the old functions.
-  patchPhase = ''
+  postPatch = ''
     sed -i s/is_numeric_type/isnumeric/g src/*.cc
     sed -i s/is_real_type/isreal/g src/*.cc
     sed -i s/is_bool_type/islogical/g src/*.cc
diff --git a/pkgs/development/octave-modules/strings/default.nix b/pkgs/development/octave-modules/strings/default.nix
index cf5acd36855b..e9344847263c 100644
--- a/pkgs/development/octave-modules/strings/default.nix
+++ b/pkgs/development/octave-modules/strings/default.nix
@@ -23,7 +23,7 @@ buildOctavePackage rec {
   # toascii is a deprecated function. Has been fixed in recent commits, but has
   # not been released yet.
   # https://sourceforge.net/p/octave/strings/ci/2db1dbb75557eef94605cb4ac682783ab78ac8d8/
-  patchPhase = ''
+  postPatch = ''
     sed -i -s -e 's/gripes.h/errwarn.h/' -e 's/gripe_/err_/g' src/*.cc
     sed -i s/toascii/double/g inst/*.m
   '';
diff --git a/pkgs/development/python-modules/aafigure/default.nix b/pkgs/development/python-modules/aafigure/default.nix
index 0b9f14571781..aeb007dff68b 100644
--- a/pkgs/development/python-modules/aafigure/default.nix
+++ b/pkgs/development/python-modules/aafigure/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   # Fix impurity. TODO: Do the font lookup using fontconfig instead of this
   # manual method. Until that is fixed, we get this whenever we run aafigure:
   #   WARNING: font not found, using PIL default font
-  patchPhase = ''
+  postPatch = ''
     sed -i "s|/usr/share/fonts|/nonexisting-fonts-path|" aafigure/PILhelper.py
   '';
 
diff --git a/pkgs/development/python-modules/acme-tiny/default.nix b/pkgs/development/python-modules/acme-tiny/default.nix
index 79c1ecffb037..6d0e57edf445 100644
--- a/pkgs/development/python-modules/acme-tiny/default.nix
+++ b/pkgs/development/python-modules/acme-tiny/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     sha256 = "378549808eece574c3b5dcea82b216534949423d5c7ac241d9419212d676bc8d";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace acme_tiny.py --replace '"openssl"' '"${openssl.bin}/bin/openssl"'
     substituteInPlace tests/test_module.py --replace '"openssl"' '"${openssl.bin}/bin/openssl"'
     substituteInPlace tests/utils.py --replace /etc/ssl/openssl.cnf ${openssl.out}/etc/ssl/openssl.cnf
diff --git a/pkgs/development/python-modules/clf/default.nix b/pkgs/development/python-modules/clf/default.nix
index 978d08051f7d..29943ab98668 100644
--- a/pkgs/development/python-modules/clf/default.nix
+++ b/pkgs/development/python-modules/clf/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
     sha256 = "abc919a1e99667f32fdde15dfb4bc527dbe22cf86a17acb78a449d7f2dfe937e";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's/==/>=/' requirements.txt
   '';
 
diff --git a/pkgs/development/python-modules/clldutils/default.nix b/pkgs/development/python-modules/clldutils/default.nix
index 697296d9a200..2970fcdee1db 100644
--- a/pkgs/development/python-modules/clldutils/default.nix
+++ b/pkgs/development/python-modules/clldutils/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     sha256 = "07ljq7v1zvaxyl6xn4a2p4097lgd5j9bz71lf05y5bz8k024mxbr";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace setup.cfg --replace "--cov" ""
   '';
 
diff --git a/pkgs/development/python-modules/compiledb/default.nix b/pkgs/development/python-modules/compiledb/default.nix
index 1892337dc2d9..63a40945d47e 100644
--- a/pkgs/development/python-modules/compiledb/default.nix
+++ b/pkgs/development/python-modules/compiledb/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   };
 
   # fix the tests
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace tests/data/multiple_commands_oneline.txt \
                       --replace /bin/echo ${coreutils}/bin/echo
   '';
diff --git a/pkgs/development/python-modules/csvw/default.nix b/pkgs/development/python-modules/csvw/default.nix
index 7ae79f4ec59f..55150acc476d 100644
--- a/pkgs/development/python-modules/csvw/default.nix
+++ b/pkgs/development/python-modules/csvw/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     pytest-mock
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace setup.cfg \
       --replace "--cov" ""
   '';
diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
index 1c24402926f3..67e18175c27b 100644
--- a/pkgs/development/python-modules/discid/default.nix
+++ b/pkgs/development/python-modules/discid/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "1fc6kvnqwaz9lrs2qgsp8wh0nabf49010r0r53wnsmpmafy315nd";
   };
 
-  patchPhase =
+  postPatch =
     let extension = stdenv.hostPlatform.extensions.sharedLibrary; in
     ''
       substituteInPlace discid/libdiscid.py \
diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
index aa88147ae7fd..507ce6c2817d 100644
--- a/pkgs/development/python-modules/discordpy/default.nix
+++ b/pkgs/development/python-modules/discordpy/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     ffmpeg
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace "discord/opus.py" \
       --replace "ctypes.util.find_library('opus')" "'${libopus}/lib/libopus.so.0'"
     substituteInPlace requirements.txt \
diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
index aaaf5708a593..e392ccb02d2d 100644
--- a/pkgs/development/python-modules/dkimpy/default.nix
+++ b/pkgs/development/python-modules/dkimpy/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   checkInputs = [ pytest ];
   propagatedBuildInputs =  [ openssl dnspython pynacl authres ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace dkim/dknewkey.py --replace \
       /usr/bin/openssl ${openssl}/bin/openssl
   '';
diff --git a/pkgs/development/python-modules/etcd/default.nix b/pkgs/development/python-modules/etcd/default.nix
index a2c4dc971cbc..439b5473b6ef 100644
--- a/pkgs/development/python-modules/etcd/default.nix
+++ b/pkgs/development/python-modules/etcd/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     sha256 = "sha256-h+jYIRSNdrGkW3tBV1ifIDEXU46EQGyeJoz/Mxym4pI=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e '13,14d;37d' setup.py
   '';
 
diff --git a/pkgs/development/python-modules/evdev/default.nix b/pkgs/development/python-modules/evdev/default.nix
index 86149cbd865a..60c36b757a3e 100644
--- a/pkgs/development/python-modules/evdev/default.nix
+++ b/pkgs/development/python-modules/evdev/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
 
   buildInputs = [ linuxHeaders ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace setup.py --replace /usr/include/linux ${linuxHeaders}/include/linux
   '';
 
diff --git a/pkgs/development/python-modules/flask-assets/default.nix b/pkgs/development/python-modules/flask-assets/default.nix
index 390657e9c823..01f77ab99909 100644
--- a/pkgs/development/python-modules/flask-assets/default.nix
+++ b/pkgs/development/python-modules/flask-assets/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "1dfdea35e40744d46aada72831f7613d67bf38e8b20ccaaa9e91fdc37aa3b8c2";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace tests/test_integration.py --replace 'static_path=' 'static_url_path='
     substituteInPlace tests/test_integration.py --replace "static_folder = '/'" "static_folder = '/x'"
     substituteInPlace tests/test_integration.py --replace "'/foo'" "'/x/foo'"
diff --git a/pkgs/development/python-modules/fusepy/default.nix b/pkgs/development/python-modules/fusepy/default.nix
index 03a5248e8e1a..18f61070c48a 100644
--- a/pkgs/development/python-modules/fusepy/default.nix
+++ b/pkgs/development/python-modules/fusepy/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   # On macOS, users are expected to install macFUSE. This means fusepy should
   # be able to find libfuse in /usr/local/lib.
-  patchPhase = lib.optionalString (!stdenv.isDarwin) ''
+  postPatch = lib.optionalString (!stdenv.isDarwin) ''
     substituteInPlace fuse.py --replace \
       "find_library('fuse')" "'${pkgs.fuse}/lib/libfuse.so'"
   '';
diff --git a/pkgs/development/python-modules/geoip2/default.nix b/pkgs/development/python-modules/geoip2/default.nix
index 65f938fd6a97..6558d2d42a3b 100644
--- a/pkgs/development/python-modules/geoip2/default.nix
+++ b/pkgs/development/python-modules/geoip2/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     sha256 = "sha256-8OgLzoCwa7OL0Iv0h31ahONU6TIJXmzPtNJ7tZj6T4M=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace requirements.txt --replace "requests>=2.24.0,<3.0.0" "requests"
   '';
 
diff --git a/pkgs/development/python-modules/gnureadline/default.nix b/pkgs/development/python-modules/gnureadline/default.nix
index 6a3b4cb4647a..5377cf554f12 100644
--- a/pkgs/development/python-modules/gnureadline/default.nix
+++ b/pkgs/development/python-modules/gnureadline/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ pkgs.ncurses ];
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace setup.py --replace "/bin/bash" "${pkgs.bash}/bin/bash"
   '';
 
diff --git a/pkgs/development/python-modules/grammalecte/default.nix b/pkgs/development/python-modules/grammalecte/default.nix
index 9aa3c4ffd031..fcc10eaa5ea0 100644
--- a/pkgs/development/python-modules/grammalecte/default.nix
+++ b/pkgs/development/python-modules/grammalecte/default.nix
@@ -14,10 +14,8 @@ buildPythonPackage rec {
     sha256 = "076jv3ywdgqqzg92bfbagc7ypy08xjq5zn4vgna6j9350fkfqhzn";
   };
 
-  patchPhase = ''
-    runHook prePatch
+  postPatch = ''
     substituteInPlace grammalecte-server.py --replace sys.version_info.major sys.version_info
-    runHook postPatch
   '';
 
   propagatedBuildInputs = [ bottle ];
diff --git a/pkgs/development/python-modules/jaraco_collections/default.nix b/pkgs/development/python-modules/jaraco_collections/default.nix
index d45d354b38e7..3b1bcbd6e560 100644
--- a/pkgs/development/python-modules/jaraco_collections/default.nix
+++ b/pkgs/development/python-modules/jaraco_collections/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ six jaraco_classes jaraco_text ];
 
   # break dependency cycle
-  patchPhase = ''
+  postPatch = ''
     sed -i "/'jaraco.text',/d" setup.py
   '';
 }
diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index 6b67818decfc..db176fb9816d 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   # The version bounds in the setup.py file are unnecessarily restrictive.
   # They have both python-slugify and slugify, don't know why
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace setup.py \
       --replace 'urllib3 >= 1.21.1, < 1.25' 'urllib3' \
       --replace " 'slugify'," " "
diff --git a/pkgs/development/python-modules/magic/default.nix b/pkgs/development/python-modules/magic/default.nix
index 45fd740e2e89..b6716d449c19 100644
--- a/pkgs/development/python-modules/magic/default.nix
+++ b/pkgs/development/python-modules/magic/default.nix
@@ -8,7 +8,7 @@ buildPythonPackage {
 
   src = pkgs.file.src;
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace python/magic.py --replace "find_library('magic')" "'${pkgs.file}/lib/libmagic${stdenv.hostPlatform.extensions.sharedLibrary}'"
   '';
 
diff --git a/pkgs/development/python-modules/mailchimp/default.nix b/pkgs/development/python-modules/mailchimp/default.nix
index 787ecb0316f7..d81bdc198a35 100644
--- a/pkgs/development/python-modules/mailchimp/default.nix
+++ b/pkgs/development/python-modules/mailchimp/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   buildInputs = [ docopt ];
   propagatedBuildInputs = [ requests ];
-  patchPhase = ''
+  postPatch = ''
     sed -i 's/==/>=/' setup.py
   '';
 
diff --git a/pkgs/development/python-modules/meinheld/default.nix b/pkgs/development/python-modules/meinheld/default.nix
index 0fced5f3e71e..a18658ebd69c 100644
--- a/pkgs/development/python-modules/meinheld/default.nix
+++ b/pkgs/development/python-modules/meinheld/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "008c76937ac2117cc69e032dc69cea9f85fc605de9bac1417f447c41c16a56d6";
   };
 
-  patchPhase = ''
+  postPatch = ''
     # Allow greenlet-1.0.0.
     # See https://github.com/mopemope/meinheld/pull/123
     substituteInPlace setup.py --replace "greenlet>=0.4.5,<0.5" "greenlet>=0.4.5,<2.0.0"
diff --git a/pkgs/development/python-modules/monotonic/default.nix b/pkgs/development/python-modules/monotonic/default.nix
index 512e86b0d2e4..e1898de3dbcc 100644
--- a/pkgs/development/python-modules/monotonic/default.nix
+++ b/pkgs/development/python-modules/monotonic/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
 
   __propagatedImpureHostDeps = lib.optional stdenv.isDarwin "/usr/lib/libc.dylib";
 
-  patchPhase = lib.optionalString stdenv.isLinux ''
+  postPatch = lib.optionalString stdenv.isLinux ''
     substituteInPlace monotonic.py --replace \
       "ctypes.util.find_library('c')" "'${stdenv.cc.libc}/lib/libc.so'"
   '';
diff --git a/pkgs/development/python-modules/napalm/hp-procurve.nix b/pkgs/development/python-modules/napalm/hp-procurve.nix
index f6ebfa980e6e..37d8882606a8 100644
--- a/pkgs/development/python-modules/napalm/hp-procurve.nix
+++ b/pkgs/development/python-modules/napalm/hp-procurve.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   };
 
   # dependency installation in setup.py doesn't work
-  patchPhase = ''
+  postPatch = ''
     echo -n > requirements.txt
   '';
 
diff --git a/pkgs/development/python-modules/ofxclient/default.nix b/pkgs/development/python-modules/ofxclient/default.nix
index 72e2be7c78bd..5484f95d00c7 100644
--- a/pkgs/development/python-modules/ofxclient/default.nix
+++ b/pkgs/development/python-modules/ofxclient/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
     sha256 = "0jdhqsbl34yn3n0x6mwsnl58c25v5lp6vr910c2hk7l74l5y7538";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace setup.py --replace '"argparse",' ""
   '';
 
diff --git a/pkgs/development/python-modules/podcats/default.nix b/pkgs/development/python-modules/podcats/default.nix
index 48504c8a3ee2..ae58b0217d0a 100644
--- a/pkgs/development/python-modules/podcats/default.nix
+++ b/pkgs/development/python-modules/podcats/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
     sha256 = "0zjdgry5n209rv19kj9yaxy7c7zq5gxr488izrgs4sc75vdzz8xc";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace podcats.py \
       --replace 'debug=True' 'debug=True, use_reloader=False'
   '';
diff --git a/pkgs/development/python-modules/pyads/default.nix b/pkgs/development/python-modules/pyads/default.nix
index a22e85154261..b51405dfcce0 100644
--- a/pkgs/development/python-modules/pyads/default.nix
+++ b/pkgs/development/python-modules/pyads/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     adslib
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace pyads/pyads_ex.py \
       --replace "ctypes.CDLL(adslib)" "ctypes.CDLL(\"${adslib}/lib/adslib.so\")"
   '';
diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
index 7370057ad720..9a73057726d9 100644
--- a/pkgs/development/python-modules/pyopengl/default.nix
+++ b/pkgs/development/python-modules/pyopengl/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pillow ];
 
-  patchPhase = let
+  postPatch = let
     ext = stdenv.hostPlatform.extensions.sharedLibrary; in ''
     # Theses lines are patching the name of dynamic libraries
     # so pyopengl can find them at runtime.
diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
index ee8d7caf779a..64f51e4682dc 100644
--- a/pkgs/development/python-modules/pytest-ansible/default.nix
+++ b/pkgs/development/python-modules/pytest-ansible/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     sha256 = "0vr015msciwzz20zplxalfmfx5hbg8rkf8vwjdg3z12fba8z8ks4";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "s/'setuptools-markdown'//g" setup.py
   '';
 
diff --git a/pkgs/development/python-modules/python-gnupg/default.nix b/pkgs/development/python-modules/python-gnupg/default.nix
index e26e60c43ec4..6e5aedf09a10 100644
--- a/pkgs/development/python-modules/python-gnupg/default.nix
+++ b/pkgs/development/python-modules/python-gnupg/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
   };
 
   # Let's make the library default to our gpg binary
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace gnupg.py \
     --replace "gpgbinary='gpg'" "gpgbinary='${gnupg}/bin/gpg'"
     substituteInPlace test_gnupg.py \
diff --git a/pkgs/development/python-modules/pythondialog/default.nix b/pkgs/development/python-modules/pythondialog/default.nix
index 3aa139b64b0c..dd2b3a9fa7d6 100644
--- a/pkgs/development/python-modules/pythondialog/default.nix
+++ b/pkgs/development/python-modules/pythondialog/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     sha256 = "b2a34a8af0a6625ccbdf45cd343b854fc6c1a85231dadc80b8805db836756323";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace dialog.py --replace ":/bin:/usr/bin" ":$out/bin"
   '';
 
diff --git a/pkgs/development/python-modules/pyverilog/default.nix b/pkgs/development/python-modules/pyverilog/default.nix
index 115014a25bbb..30dcc727b8d1 100644
--- a/pkgs/development/python-modules/pyverilog/default.nix
+++ b/pkgs/development/python-modules/pyverilog/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  patchPhase = ''
+  postPatch = ''
     # The path to Icarus can still be overridden via an environment variable at runtime.
     substituteInPlace pyverilog/vparser/preprocessor.py \
       --replace "iverilog = 'iverilog'" "iverilog = '${verilog}/bin/iverilog'"
diff --git a/pkgs/development/python-modules/requests-mock/default.nix b/pkgs/development/python-modules/requests-mock/default.nix
index 85d7c47baae3..6ace18f4a09d 100644
--- a/pkgs/development/python-modules/requests-mock/default.nix
+++ b/pkgs/development/python-modules/requests-mock/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     sha256 = "8d72abe54546c1fc9696fa1516672f1031d72a55a1d66c85184f972a24ba0eba";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's@python@${python.interpreter}@' .testr.conf
   '';
 
diff --git a/pkgs/development/python-modules/requestsexceptions/default.nix b/pkgs/development/python-modules/requestsexceptions/default.nix
index 55b320955351..e45ec524023e 100644
--- a/pkgs/development/python-modules/requestsexceptions/default.nix
+++ b/pkgs/development/python-modules/requestsexceptions/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ pbr ];
 
   # upstream hacking package is not required for functional testing
-  patchPhase = ''
+  postPatch = ''
     sed -i '/^hacking/d' test-requirements.txt
   '';
 
diff --git a/pkgs/development/python-modules/segments/default.nix b/pkgs/development/python-modules/segments/default.nix
index f1c0ad3bf0ef..29a69d37afbd 100644
--- a/pkgs/development/python-modules/segments/default.nix
+++ b/pkgs/development/python-modules/segments/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     sha256 = "04yc8q79zk09xj0wnal0vdg5azi9jlarfmf2iyljqyr80p79gwvv";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace setup.cfg --replace "--cov" ""
   '';
 
diff --git a/pkgs/development/python-modules/sigtools/default.nix b/pkgs/development/python-modules/sigtools/default.nix
index 49ba916b481c..73b70f22073b 100644
--- a/pkgs/development/python-modules/sigtools/default.nix
+++ b/pkgs/development/python-modules/sigtools/default.nix
@@ -20,7 +20,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ funcsigs six ];
 
-  patchPhase = ''sed -i s/test_suite="'"sigtools.tests"'"/test_suite="'"unittest2.collector"'"/ setup.py'';
+  postPatch = ''
+    sed -i s/test_suite="'"sigtools.tests"'"/test_suite="'"unittest2.collector"'"/ setup.py
+  '';
 
   # repeated_test no longer exists in nixpkgs
   # Also see: https://github.com/epsy/sigtools/issues/26
diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
index 4e4a807729cf..89032a1ae3f2 100644
--- a/pkgs/development/python-modules/solo-python/default.nix
+++ b/pkgs/development/python-modules/solo-python/default.nix
@@ -26,7 +26,7 @@
     sha256 = "sha256-OguAHeNpom+zthREzdhejy5HJUIumrtwB0WJAwUNiSA=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i '/fido2/c\"fido2",' pyproject.toml
   '';
 
diff --git a/pkgs/development/python-modules/sparqlwrapper/default.nix b/pkgs/development/python-modules/sparqlwrapper/default.nix
index 0660b8a403ce..e1a826c56b28 100644
--- a/pkgs/development/python-modules/sparqlwrapper/default.nix
+++ b/pkgs/development/python-modules/sparqlwrapper/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   };
 
   # break circular dependency loop
-  patchPhase = ''
+  postPatch = ''
     sed -i '/rdflib/d' setup.cfg
   '';
 
diff --git a/pkgs/development/python-modules/statsd/default.nix b/pkgs/development/python-modules/statsd/default.nix
index da455c02d670..3a9db293152a 100644
--- a/pkgs/development/python-modules/statsd/default.nix
+++ b/pkgs/development/python-modules/statsd/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   checkInputs = [ nose mock ];
 
-  patchPhase = ''
+  postPatch = ''
     # Failing test: ERROR: statsd.tests.test_ipv6_resolution_udp
     sed -i 's/test_ipv6_resolution_udp/noop/' statsd/tests.py
     # well this is a noop, but so it was before
diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index 137f6b136a78..2614405c4884 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
     sha256 = "818cb61281ed3f75ba4da9b68cb69486bed9474d2db4e0aa16e482053117452c";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace telethon/crypto/libssl.py --replace \
       "ctypes.util.find_library('ssl')" "'${lib.getLib openssl}/lib/libssl.so'"
   '';
diff --git a/pkgs/development/python-modules/txgithub/default.nix b/pkgs/development/python-modules/txgithub/default.nix
index 45e366764980..eec2e80df601 100644
--- a/pkgs/development/python-modules/txgithub/default.nix
+++ b/pkgs/development/python-modules/txgithub/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ pyopenssl twisted service-identity ];
 
   # fix python3 issues
-  patchPhase = ''
+  postPatch = ''
     sed -i 's/except usage.UsageError, errortext/except usage.UsageError as errortext/' txgithub/scripts/create_token.py
     sed -i 's/except usage.UsageError, errortext/except usage.UsageError as errortext/' txgithub/scripts/gist.py
     sed -i 's/print response\[\x27html_url\x27\]/print(response\[\x27html_url\x27\])/' txgithub/scripts/gist.py
diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
index 538055b98909..80bd97ff3240 100644
--- a/pkgs/development/python-modules/websockets/default.nix
+++ b/pkgs/development/python-modules/websockets/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   # Tests fail on Darwin with `OSError: AF_UNIX path too long`
   doCheck = !stdenv.isDarwin;
 
-  patchPhase = ''
+  postPatch = ''
     # Disable all tests that need to terminate within a predetermined amount of
     # time. This is nondeterministic.
     sed -i 's/with self.assertCompletesWithin.*:/if True:/' \
diff --git a/pkgs/development/python-modules/xcffib/default.nix b/pkgs/development/python-modules/xcffib/default.nix
index cb9e1ddf921c..2029c8eb3db5 100644
--- a/pkgs/development/python-modules/xcffib/default.nix
+++ b/pkgs/development/python-modules/xcffib/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     sha256 = "12949cfe2e68c806efd57596bb9bf3c151f399d4b53e15d1101b2e9baaa66f5a";
   };
 
-  patchPhase = ''
+  postPatch = ''
     # Hardcode cairo library path
     sed -e 's,ffi\.dlopen(,&"${xorg.libxcb.out}/lib/" + ,' -i xcffib/__init__.py
   '';
diff --git a/pkgs/development/python-modules/ydiff/default.nix b/pkgs/development/python-modules/ydiff/default.nix
index e7452b89a539..0d1eb8f327ff 100644
--- a/pkgs/development/python-modules/ydiff/default.nix
+++ b/pkgs/development/python-modules/ydiff/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
     sha256 = "f5430577ecd30974d766ee9b8333e06dc76a947b4aae36d39612a0787865a121";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ydiff.py \
       --replace "['git'" "['${gitMinimal}/bin/git'" \
       --replace "['hg'" "['${mercurial}/bin/hg'" \
diff --git a/pkgs/development/python2-modules/pysqlite/default.nix b/pkgs/development/python2-modules/pysqlite/default.nix
index 09cc312223ad..c232e117697f 100644
--- a/pkgs/development/python2-modules/pysqlite/default.nix
+++ b/pkgs/development/python2-modules/pysqlite/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   # it a propagated input.
   propagatedBuildInputs = [ pkgs.sqlite ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace "setup.cfg"                                     \
             --replace "/usr/local/include" "${pkgs.sqlite.dev}/include"   \
             --replace "/usr/local/lib" "${pkgs.sqlite.out}/lib"
diff --git a/pkgs/development/tools/abuild/default.nix b/pkgs/development/tools/abuild/default.nix
index a597213b866c..450cae97758f 100644
--- a/pkgs/development/tools/abuild/default.nix
+++ b/pkgs/development/tools/abuild/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     file
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./Makefile \
       --replace 'chmod 4555' '#chmod 4555'
   '';
diff --git a/pkgs/development/tools/analysis/valkyrie/default.nix b/pkgs/development/tools/analysis/valkyrie/default.nix
index fd24362bab17..dcc9fd7ce57b 100644
--- a/pkgs/development/tools/analysis/valkyrie/default.nix
+++ b/pkgs/development/tools/analysis/valkyrie/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0hwvsncf62mdkahwj9c8hpmm94c1wr5jn89370k6rj894kxry2x7";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i '1s;^;#include <unistd.h>\n;' src/objects/tool_object.cpp
     sed -i '1s;^;#include <unistd.h>\n;' src/utils/vk_config.cpp
     sed -i '1s;^;#include <sys/types.h>\n;' src/utils/vk_config.cpp
diff --git a/pkgs/development/tools/dapper/default.nix b/pkgs/development/tools/dapper/default.nix
index 8e3160b4cddc..75d6c04c3273 100644
--- a/pkgs/development/tools/dapper/default.nix
+++ b/pkgs/development/tools/dapper/default.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
   };
   vendorSha256 = null;
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace main.go --replace 0.0.0 ${version}
   '';
 
diff --git a/pkgs/development/tools/hexio/default.nix b/pkgs/development/tools/hexio/default.nix
index 0b4e474515ab..f99c231bc412 100644
--- a/pkgs/development/tools/hexio/default.nix
+++ b/pkgs/development/tools/hexio/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ pcsclite pth python2 ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace '-I/usr/local/include/PCSC/' '-I${lib.getDev pcsclite}/include/PCSC/' \
       --replace '-L/usr/local/lib/pth' '-I${pth}/lib/'
diff --git a/pkgs/development/tools/literate-programming/nuweb/default.nix b/pkgs/development/tools/literate-programming/nuweb/default.nix
index 72dc1ba21865..102ce3641473 100644
--- a/pkgs/development/tools/literate-programming/nuweb/default.nix
+++ b/pkgs/development/tools/literate-programming/nuweb/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ tex ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -ie 's|nuweb -r|./nuweb -r|' Makefile
   '';
 
diff --git a/pkgs/development/tools/misc/abi-dumper/default.nix b/pkgs/development/tools/misc/abi-dumper/default.nix
index 6dd2bf41ba6f..d1491090951e 100644
--- a/pkgs/development/tools/misc/abi-dumper/default.nix
+++ b/pkgs/development/tools/misc/abi-dumper/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "1i00rfnddrrb9lb1l6ib19g3a76pyasl9lb7rqz2p998gav1gjp2";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace abi-dumper.pl \
       --replace eu-readelf ${elfutils}/bin/eu-readelf \
       --replace vtable-dumper ${vtable-dumper}/bin/vtable-dumper \
diff --git a/pkgs/development/tools/misc/cflow/default.nix b/pkgs/development/tools/misc/cflow/default.nix
index ab9966c6fca6..52310fce9486 100644
--- a/pkgs/development/tools/misc/cflow/default.nix
+++ b/pkgs/development/tools/misc/cflow/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-0BFGyvkAHiZhM0F8KoJYpktfwW/LCCoU9lKCBNDJcIY=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace "src/cflow.h"					\
       --replace "/usr/bin/cpp"						\
                 "$(cat ${stdenv.cc}/nix-support/orig-cc)/bin/cpp"
diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
index bb0269d0cc3b..3f6174973a9c 100644
--- a/pkgs/development/tools/misc/premake/5.nix
+++ b/pkgs/development/tools/misc/premake/5.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = optionals stdenv.isDarwin [ Foundation readline ];
 
-  patchPhase = optional stdenv.isDarwin ''
+  postPatch = optional stdenv.isDarwin ''
     substituteInPlace premake5.lua \
       --replace -mmacosx-version-min=10.4 -mmacosx-version-min=10.5
   '';
diff --git a/pkgs/development/tools/misc/sloccount/default.nix b/pkgs/development/tools/misc/sloccount/default.nix
index fc619612a48b..ed81133b09b3 100644
--- a/pkgs/development/tools/misc/sloccount/default.nix
+++ b/pkgs/development/tools/misc/sloccount/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   # Make sure the Flex-generated files are newer than the `.l' files, so that
   # Flex isn't needed to recompile them.
-  patchPhase = ''
+  postPatch = ''
     for file in *
     do
       if grep -q /usr/bin/perl "$file"
diff --git a/pkgs/development/tools/misc/tet/default.nix b/pkgs/development/tools/misc/tet/default.nix
index 6bfcb3129236..8dde80a7e44f 100644
--- a/pkgs/development/tools/misc/tet/default.nix
+++ b/pkgs/development/tools/misc/tet/default.nix
@@ -11,7 +11,9 @@ stdenv.mkDerivation ({
 
   buildInputs = [ ];
 
-  patchPhase = "chmod +x configure";
+  postPatch = ''
+    chmod +x configure
+  '';
 
   configurePhase = "./configure -t lite";
 
diff --git a/pkgs/development/tools/pgformatter/default.nix b/pkgs/development/tools/pgformatter/default.nix
index 16ef0a99390e..418eed827998 100644
--- a/pkgs/development/tools/pgformatter/default.nix
+++ b/pkgs/development/tools/pgformatter/default.nix
@@ -19,7 +19,7 @@ perlPackages.buildPerlPackage rec {
   installTargets = [ "pure_install" ];
 
   # Makefile.PL only accepts DESTDIR and INSTALLDIRS, but we need to set more to make this work for NixOS.
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace pg_format \
       --replace "#!/usr/bin/env perl" "#!/usr/bin/perl"
     substituteInPlace Makefile.PL \
diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
index ab75664f5a4b..049c4c531075 100644
--- a/pkgs/development/tools/sauce-connect/default.nix
+++ b/pkgs/development/tools/sauce-connect/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ unzip ];
 
-  patchPhase = lib.optionalString stdenv.isLinux ''
+  postPatch = lib.optionalString stdenv.isLinux ''
     patchelf \
       --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath "$out/lib:${makeLibraryPath [zlib]}" \
diff --git a/pkgs/development/web/kcgi/default.nix b/pkgs/development/web/kcgi/default.nix
index 8845924d886a..7abee1d13b30 100644
--- a/pkgs/development/web/kcgi/default.nix
+++ b/pkgs/development/web/kcgi/default.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
     rev = "VERSION_${underscoreVersion}";
     sha256 = "0ha6r7bcgf6pcn5gbd2sl7835givhda1jql49c232f1iair1yqyp";
   };
-  patchPhase = ''substituteInPlace configure \
-    --replace /usr/local /
+  postPatch = ''
+    substituteInPlace configure --replace /usr/local /
   '';
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/games/20kly/default.nix b/pkgs/games/20kly/default.nix
index 0cc61367e28e..5839df58e8fa 100644
--- a/pkgs/games/20kly/default.nix
+++ b/pkgs/games/20kly/default.nix
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1zxsxg49a02k7zidx3kgk2maa0vv0n1f9wrl5vch07sq3ghvpphx";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace lightyears \
       --replace \
         "LIGHTYEARS_DIR = \".\"" \
diff --git a/pkgs/games/alienarena/default.nix b/pkgs/games/alienarena/default.nix
index 39b232b267c3..5d9e1c099c7b 100644
--- a/pkgs/games/alienarena/default.nix
+++ b/pkgs/games/alienarena/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ libjpeg libX11 curl libogg libvorbis
                   freetype openal libGL libXxf86vm ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./configure \
       --replace libopenal.so.1 ${openal}/lib/libopenal.so.1 \
       --replace libGL.so.1 ${libGL}/lib/libGL.so.1
diff --git a/pkgs/games/among-sus/default.nix b/pkgs/games/among-sus/default.nix
index be9ecc7adf57..5f5c7309ea19 100644
--- a/pkgs/games/among-sus/default.nix
+++ b/pkgs/games/among-sus/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     sha256 = "0j1158nczhvy5i1ykvzvhlv4ndhibgng0dq1lw2bmi8q6k1q1s0w";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's/port = 1234/port = ${port}/g' main.c
   '';
 
diff --git a/pkgs/games/colobot/data.nix b/pkgs/games/colobot/data.nix
index 761c68c15e81..4a8bff0f2679 100644
--- a/pkgs/games/colobot/data.nix
+++ b/pkgs/games/colobot/data.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = false;
   # Build procedure requires the data folder
-  patchPhase = ''
+  postPatch = ''
     cp -r $src localSrc
     chmod +w localSrc/help/bots/po
     find -type d -exec chmod +w {} \;
diff --git a/pkgs/games/dhewm3/default.nix b/pkgs/games/dhewm3/default.nix
index da75f3fd5d1b..05ea509fb51b 100644
--- a/pkgs/games/dhewm3/default.nix
+++ b/pkgs/games/dhewm3/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   # Add libGLU libGL linking
-  patchPhase = ''
+  postPatch = ''
     sed -i 's/\<idlib\()\?\)$/idlib GL\1/' neo/CMakeLists.txt
   '';
 
diff --git a/pkgs/games/egoboo/default.nix b/pkgs/games/egoboo/default.nix
index 32678ecdf093..c2abf5ac2e8a 100644
--- a/pkgs/games/egoboo/default.nix
+++ b/pkgs/games/egoboo/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     I keep it here for future updates.
 
     # Some files have to go to $HOME, but we put them in the 'shared'.
-    patchPhase = ''
+    postPatch = ''
       sed -i -e 's,''${HOME}/.''${PROJ_NAME},''${PREFIX}/share/games/''${PROJ_NAME},g' Makefile
     '';
 
diff --git a/pkgs/games/galaxis/default.nix b/pkgs/games/galaxis/default.nix
index a3847e73c8da..3f696821866e 100644
--- a/pkgs/games/galaxis/default.nix
+++ b/pkgs/games/galaxis/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses xmlto ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i\
      -e 's|^install: galaxis\.6 uninstall|install: galaxis.6|'\
      -e 's|usr/||g' -e 's|ROOT|DESTDIR|g'\
diff --git a/pkgs/games/newtonwars/default.nix b/pkgs/games/newtonwars/default.nix
index 0be3d9bf7a0e..ba519d9efb0c 100644
--- a/pkgs/games/newtonwars/default.nix
+++ b/pkgs/games/newtonwars/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ freeglut libGL libGLU ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "s;font24.raw;$out/share/font24.raw;g" display.c
   '';
 
diff --git a/pkgs/games/oilrush/default.nix b/pkgs/games/oilrush/default.nix
index b78baee725d4..a8f065b76723 100644
--- a/pkgs/games/oilrush/default.nix
+++ b/pkgs/games/oilrush/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
     cd oilrush
     "$shell" "$src" --tar xf
   '';
-  patchPhase = ''
+  postPatch = ''
     cd bin
     for f in launcher_$arch libQtCoreUnigine_$arch.so.4 OilRush_$arch
     do
diff --git a/pkgs/games/openlierox/default.nix b/pkgs/games/openlierox/default.nix
index 12d00f28ffc1..a3800096ac39 100644
--- a/pkgs/games/openlierox/default.nix
+++ b/pkgs/games/openlierox/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     cmakeFlags="$cmakeFlags -DSYSTEM_DATA_DIR=$out/share"
   '';
 
-  patchPhase = ''
+  postPatch = ''
     sed -i s,curl/types.h,curl/curl.h, include/HTTP.h src/common/HTTP.cpp
   '';
 
diff --git a/pkgs/games/pentobi/default.nix b/pkgs/games/pentobi/default.nix
index e0bd6909fb94..be5c8ac72f79 100644
--- a/pkgs/games/pentobi/default.nix
+++ b/pkgs/games/pentobi/default.nix
@@ -16,7 +16,7 @@ mkDerivation rec {
   nativeBuildInputs = [ cmake docbook_xsl qttools ];
   buildInputs = [ appstream qtbase qtsvg qtquickcontrols2 qtwebview itstool librsvg ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace pentobi_thumbnailer/CMakeLists.txt --replace "/manpages" "/share/xml/docbook-xsl/manpages/"
     substituteInPlace pentobi/unix/CMakeLists.txt --replace "/manpages" "/share/xml/docbook-xsl/manpages/"
     substituteInPlace pentobi/docbook/CMakeLists.txt --replace "/html" "/share/xml/docbook-xsl/html"
diff --git a/pkgs/games/teetertorture/default.nix b/pkgs/games/teetertorture/default.nix
index 6e18dbae07b2..84ee851c1b60 100644
--- a/pkgs/games/teetertorture/default.nix
+++ b/pkgs/games/teetertorture/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     sed -i s,data/,$out/share/teetertorture/, src/teetertorture.c
   '';
 
-  patchPhase = ''
+  postPatch = ''
     sed -i '/free(home)/d' src/teetertorture.c
   '';
 
diff --git a/pkgs/games/xconq/default.nix b/pkgs/games/xconq/default.nix
index 2d28090c595c..5e7f6c877ace 100644
--- a/pkgs/games/xconq/default.nix
+++ b/pkgs/games/xconq/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  patchPhase = ''
+  postPatch = ''
     # Fix Makefiles
     find . -name 'Makefile.in' -exec sed -re 's@^        ( *)(cd|[&][&])@	\1\2@' -i '{}' ';'
     find . -name 'Makefile.in' -exec sed -e '/chown/d; /chgrp/d' -i '{}' ';'
diff --git a/pkgs/games/xtris/default.nix b/pkgs/games/xtris/default.nix
index 2263a46187e9..83d7549b9b2f 100644
--- a/pkgs/games/xtris/default.nix
+++ b/pkgs/games/xtris/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "1vqva99lyv7r6f9c7yikk8ahcfh9aq3clvwm4pz964wlbr9mj1v6";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i '
       s:/usr/local/bin:'$out'/bin:
       s:/usr/local/man:'$out'/share/man:
diff --git a/pkgs/misc/cups/drivers/brgenml1cupswrapper/default.nix b/pkgs/misc/cups/drivers/brgenml1cupswrapper/default.nix
index e309e8e8b264..903abeee670a 100644
--- a/pkgs/misc/cups/drivers/brgenml1cupswrapper/default.nix
+++ b/pkgs/misc/cups/drivers/brgenml1cupswrapper/default.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  patchPhase = ''
+  postPatch = ''
     WRAPPER=opt/brother/Printers/BrGenML1/cupswrapper/brother_lpdwrapper_BrGenML1
     PAPER_CFG=opt/brother/Printers/BrGenML1/cupswrapper/paperconfigml1
 
diff --git a/pkgs/misc/cups/drivers/brgenml1lpr/default.nix b/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
index 1e838db93263..48cfc8972774 100644
--- a/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
+++ b/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  patchPhase = ''
+  postPatch = ''
     INFDIR=opt/brother/Printers/BrGenML1/inf
     LPDDIR=opt/brother/Printers/BrGenML1/lpd
 
diff --git a/pkgs/misc/cups/drivers/estudio/default.nix b/pkgs/misc/cups/drivers/estudio/default.nix
index 1af8d1f575b8..073df433c3de 100644
--- a/pkgs/misc/cups/drivers/estudio/default.nix
+++ b/pkgs/misc/cups/drivers/estudio/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ perl ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs lib/
     gunzip                share/cups/model/Toshiba/TOSHIBA_ColorMFP_CUPS.gz
     sed -i "s+/usr+$out+" share/cups/model/Toshiba/TOSHIBA_ColorMFP_CUPS
diff --git a/pkgs/misc/cups/drivers/mfcj470dwcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcj470dwcupswrapper/default.nix
index dc54611d335a..8cde03d3f7b4 100644
--- a/pkgs/misc/cups/drivers/mfcj470dwcupswrapper/default.nix
+++ b/pkgs/misc/cups/drivers/mfcj470dwcupswrapper/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ mfcj470dwlpr ];
 
-  patchPhase = ''
+  postPatch = ''
     WRAPPER=cupswrapper/cupswrappermfcj470dw
 
     substituteInPlace $WRAPPER \
diff --git a/pkgs/misc/drivers/moltengamepad/default.nix b/pkgs/misc/drivers/moltengamepad/default.nix
index 747866b9cfc9..989b424992bc 100644
--- a/pkgs/misc/drivers/moltengamepad/default.nix
+++ b/pkgs/misc/drivers/moltengamepad/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     cp moltengamepad $out/bin
   '';
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e '159d;161d;472d;473d;474d;475d' source/eventlists/key_list.cpp
   '';
 
diff --git a/pkgs/misc/sailsd/default.nix b/pkgs/misc/sailsd/default.nix
index d2f91c42638a..ba6b1e95f0e7 100644
--- a/pkgs/misc/sailsd/default.nix
+++ b/pkgs/misc/sailsd/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     chmod 755 -R $sourceRoot/libsailing
   '';
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace gcc cc
   '';
diff --git a/pkgs/misc/screensavers/i3lock-pixeled/default.nix b/pkgs/misc/screensavers/i3lock-pixeled/default.nix
index cb7a2fd1e184..36a7832dd3c9 100644
--- a/pkgs/misc/screensavers/i3lock-pixeled/default.nix
+++ b/pkgs/misc/screensavers/i3lock-pixeled/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     "PREFIX=$(out)/bin"
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace i3lock-pixeled \
        --replace i3lock    "${i3lock}/bin/i3lock" \
        --replace convert   "${imagemagick}/bin/convert" \
diff --git a/pkgs/os-specific/linux/915resolution/default.nix b/pkgs/os-specific/linux/915resolution/default.nix
index b67d737034e4..7c37e168f46c 100644
--- a/pkgs/os-specific/linux/915resolution/default.nix
+++ b/pkgs/os-specific/linux/915resolution/default.nix
@@ -9,7 +9,10 @@ stdenv.mkDerivation rec {
     sha256 = "0hmmy4kkz3x6yigz6hk99416ybznd67dpjaxap50nhay9f1snk5n";
   };
 
-  patchPhase = "rm *.o";
+  postPatch = ''
+    rm *.o
+  '';
+
   installPhase = "mkdir -p $out/sbin; cp 915resolution $out/sbin/";
 
   meta = with lib; {
diff --git a/pkgs/os-specific/linux/alsa-project/alsa-tools/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-tools/default.nix
index 8b9abb74036b..ba171630f227 100644
--- a/pkgs/os-specific/linux/alsa-project/alsa-tools/default.nix
+++ b/pkgs/os-specific/linux/alsa-project/alsa-tools/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ alsa-lib gtk2 gtk3 fltk13 ];
 
-  patchPhase = ''
+  postPatch = ''
     export tools="as10k1 hda-verb hdspmixer echomixer hdajackretask hdspconf hwmixvolume mixartloader rmedigicontrol sscape_ctl vxloader envy24control hdajacksensetest hdsploader ld10k1 pcxhrloader sb16_csp us428control"
     # export tools="as10k1 hda-verb hdspmixer qlo10k1 seq usx2yloader echomixer hdajackretask hdspconf hwmixvolume mixartloader rmedigicontrol sscape_ctl vxloader envy24control hdajacksensetest hdsploader ld10k1 pcxhrloader sb16_csp us428control"
   '';
diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
index 2a98aa82ebbd..be0b061a9925 100644
--- a/pkgs/os-specific/linux/anbox/default.nix
+++ b/pkgs/os-specific/linux/anbox/default.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     systemd
   ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs scripts
 
     cat >cmake/FindGMock.cmake <<'EOF'
diff --git a/pkgs/os-specific/linux/beefi/default.nix b/pkgs/os-specific/linux/beefi/default.nix
index 959a43faea91..149ad27942aa 100644
--- a/pkgs/os-specific/linux/beefi/default.nix
+++ b/pkgs/os-specific/linux/beefi/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     systemd
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace beefi \
       --replace objcopy ${binutils-unwrapped}/bin/objcopy \
       --replace /usr/lib/systemd ${systemd}/lib/systemd
diff --git a/pkgs/os-specific/linux/cpufrequtils/default.nix b/pkgs/os-specific/linux/cpufrequtils/default.nix
index d64996c4961e..5cc004e841f0 100644
--- a/pkgs/os-specific/linux/cpufrequtils/default.nix
+++ b/pkgs/os-specific/linux/cpufrequtils/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     ./remove-pot-creation-date.patch
   ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -e "s@= /usr/bin/@= @g" \
       -e "s@/usr/@$out/@" \
       -i Makefile
diff --git a/pkgs/os-specific/linux/cpuid/default.nix b/pkgs/os-specific/linux/cpuid/default.nix
index 86a873e06368..37d27c8ec6e1 100644
--- a/pkgs/os-specific/linux/cpuid/default.nix
+++ b/pkgs/os-specific/linux/cpuid/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   # The Makefile hardcodes $(BUILDROOT)/usr as installation
   # destination. Just nuke all mentions of /usr to get the right
   # installation location.
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's,/usr/,/,' Makefile
   '';
 
diff --git a/pkgs/os-specific/linux/intel-ocl/default.nix b/pkgs/os-specific/linux/intel-ocl/default.nix
index b1451421d69b..2aae20e01a2f 100644
--- a/pkgs/os-specific/linux/intel-ocl/default.nix
+++ b/pkgs/os-specific/linux/intel-ocl/default.nix
@@ -32,9 +32,7 @@ stdenv.mkDerivation rec {
     rpmextract source/intel-opencl-cpu-r${version}.x86_64.rpm
   '';
 
-  patchPhase = ''
-    runHook prePatch
-
+  postPatch = ''
     # Remove libOpenCL.so, since we use ocl-icd's libOpenCL.so instead and this would cause a clash.
     rm opt/intel/opencl/libOpenCL.so*
 
@@ -42,8 +40,6 @@ stdenv.mkDerivation rec {
     for lib in opt/intel/opencl/*.so; do
       patchelf --set-rpath "${libPath}:$out/lib/intel-ocl" $lib || true
     done
-
-    runHook postPatch
   '';
 
   buildPhase = ''
diff --git a/pkgs/os-specific/linux/lightum/default.nix b/pkgs/os-specific/linux/lightum/default.nix
index 95b766aec05b..7022661032ca 100644
--- a/pkgs/os-specific/linux/lightum/default.nix
+++ b/pkgs/os-specific/linux/lightum/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
     systemd
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace "libsystemd-login" "libsystemd"
   '';
diff --git a/pkgs/os-specific/linux/otpw/default.nix b/pkgs/os-specific/linux/otpw/default.nix
index 14381ac68c16..c6a218b0f6d3 100644
--- a/pkgs/os-specific/linux/otpw/default.nix
+++ b/pkgs/os-specific/linux/otpw/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "1k3hc7xbxz6hkc55kvddi3cibafwf93ivn58sy1l888d3l5dwmrk";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's/^CFLAGS.*/CFLAGS=-O2 -fPIC/' Makefile
     sed -i -e 's,PATH=.*;,,' conf.h
     sed -i -e '/ENTROPY_ENV/d' otpw-gen.c
diff --git a/pkgs/os-specific/linux/pam_ccreds/default.nix b/pkgs/os-specific/linux/pam_ccreds/default.nix
index 4b2cc7a3822b..63c9ee746aa4 100644
--- a/pkgs/os-specific/linux/pam_ccreds/default.nix
+++ b/pkgs/os-specific/linux/pam_ccreds/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     url = "https://www.padl.com/download/pam_ccreds-${version}.tar.gz";
     sha256 = "1h7zyg1b1h69civyvrj95w22dg0y7lgw3hq4gqkdcg35w1y76fhz";
   };
-  patchPhase = ''
+  postPatch = ''
     sed 's/-o root -g root//' -i Makefile.in
   '';
 
diff --git a/pkgs/os-specific/linux/pcmciautils/default.nix b/pkgs/os-specific/linux/pcmciautils/default.nix
index bca58bd808eb..aa40d765d9a3 100644
--- a/pkgs/os-specific/linux/pcmciautils/default.nix
+++ b/pkgs/os-specific/linux/pcmciautils/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [udev bison sysfsutils kmod flex];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "
       s,/sbin/modprobe,${kmod}&,;
       s,/lib/udev/,$out/sbin/,;
diff --git a/pkgs/os-specific/linux/perf-tools/default.nix b/pkgs/os-specific/linux/perf-tools/default.nix
index 8c3e31e45384..5c3e9c8f03fc 100644
--- a/pkgs/os-specific/linux/perf-tools/default.nix
+++ b/pkgs/os-specific/linux/perf-tools/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ perl ];
 
-  patchPhase =
+  postPatch =
     ''
       for i in execsnoop iolatency iosnoop kernel/funcslower killsnoop opensnoop; do
         substituteInPlace $i \
diff --git a/pkgs/os-specific/linux/radeontop/default.nix b/pkgs/os-specific/linux/radeontop/default.nix
index 9e9cb5845e4e..fc2abcab3aac 100644
--- a/pkgs/os-specific/linux/radeontop/default.nix
+++ b/pkgs/os-specific/linux/radeontop/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace getver.sh --replace ver=unknown ver=${version}
     substituteInPlace Makefile --replace pkg-config "$PKG_CONFIG"
   '';
diff --git a/pkgs/os-specific/linux/tuna/default.nix b/pkgs/os-specific/linux/tuna/default.nix
index 0e621a24f081..918b502dba39 100644
--- a/pkgs/os-specific/linux/tuna/default.nix
+++ b/pkgs/os-specific/linux/tuna/default.nix
@@ -22,7 +22,7 @@ buildPythonApplication rec {
     sha256 = "sha256-lRHlbdCQ0NcjcWgLvCze67kN8NsK0f5RmKfPbkHhk78=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     mv tuna-cmd.py tuna/cmd.py
 
     substituteInPlace setup.py \
diff --git a/pkgs/os-specific/linux/v86d/default.nix b/pkgs/os-specific/linux/v86d/default.nix
index dbc98344c5ec..b5a2833d4d02 100644
--- a/pkgs/os-specific/linux/v86d/default.nix
+++ b/pkgs/os-specific/linux/v86d/default.nix
@@ -18,7 +18,7 @@ in stdenv.mkDerivation rec {
     hash = "sha256-95LRzVbO/DyddmPwQNNQ290tasCGoQk7FDHlst6LkbA=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs configure
   '';
 
diff --git a/pkgs/servers/dns/nsd/default.nix b/pkgs/servers/dns/nsd/default.nix
index 251e4424578c..1c230e9bedf4 100644
--- a/pkgs/servers/dns/nsd/default.nix
+++ b/pkgs/servers/dns/nsd/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
           "--with-configdir=etc/nsd"
         ];
 
-  patchPhase = ''
+  postPatch = ''
     sed 's@$(INSTALL_DATA) nsd.conf.sample $(DESTDIR)$(nsdconfigfile).sample@@g' -i Makefile.in
   '';
 
diff --git a/pkgs/servers/foundationdb/python.nix b/pkgs/servers/foundationdb/python.nix
index 29d1f0906df7..aedf4455ed00 100644
--- a/pkgs/servers/foundationdb/python.nix
+++ b/pkgs/servers/foundationdb/python.nix
@@ -7,7 +7,7 @@ buildPythonPackage {
   src = foundationdb.pythonsrc;
   unpackCmd = "tar xf $curSrc";
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./fdb/impl.py \
       --replace libfdb_c.so "${foundationdb.lib}/lib/libfdb_c.so"
   '';
diff --git a/pkgs/servers/http/apache-modules/mod_wsgi/default.nix b/pkgs/servers/http/apache-modules/mod_wsgi/default.nix
index 945f34ac9161..9de9727b7df7 100644
--- a/pkgs/servers/http/apache-modules/mod_wsgi/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_wsgi/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ apacheHttpd python ncurses ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -r -i -e "s|^LIBEXECDIR=.*$|LIBEXECDIR=$out/modules|" \
       ${if stdenv.isDarwin then "-e 's|/usr/bin/lipo|lipo|'" else ""} \
       configure
diff --git a/pkgs/servers/icingaweb2/theme-snow/default.nix b/pkgs/servers/icingaweb2/theme-snow/default.nix
index 9b571b948b52..1844f89ba089 100644
--- a/pkgs/servers/icingaweb2/theme-snow/default.nix
+++ b/pkgs/servers/icingaweb2/theme-snow/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "1c974v85mbsis52y2knwzh33996q8sza7pqrcs6ydx033s0rxjrp";
   };
 
-  patchPhase = ''
+  postPatch = ''
     # Module info contains some fancy ascii art which breaks the module list
 
     awk -i inplace 'BEGIN {empty=0;write=1;}{if ($0 == ""){empty++;};if(empty==2){write=0};if (write==1){print $0}}' module.info
diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index c3f97ce779f9..345099cc8084 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   # 2022-06-28: Python 3 is already supported in klipper, alas shebangs remained
   # the same - we replace them in patchPhase.
-  patchPhase = ''
+  postPatch = ''
     for F in klippy.py console.py parsedump.py; do
       substituteInPlace $F \
         --replace '/usr/bin/env python2' '/usr/bin/env python'
diff --git a/pkgs/servers/misc/taskserver/default.nix b/pkgs/servers/misc/taskserver/default.nix
index bbd2a4a70da4..d6b0f8bb2d76 100644
--- a/pkgs/servers/misc/taskserver/default.nix
+++ b/pkgs/servers/misc/taskserver/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "1d110q9vw8g5syzihxymik7hd27z1592wkpz55kya6lphzk8i13v";
   };
 
-  patchPhase = ''
+  postPatch = ''
     pkipath=$out/share/taskd/pki
     mkdir -p $pkipath
     cp -r pki/* $pkipath
diff --git a/pkgs/servers/uftp/default.nix b/pkgs/servers/uftp/default.nix
index 2a80f5ca28de..ecd980b341d6 100644
--- a/pkgs/servers/uftp/default.nix
+++ b/pkgs/servers/uftp/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "man" ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace makefile --replace gcc cc
   '';
 
diff --git a/pkgs/servers/web-apps/shaarli/default.nix b/pkgs/servers/web-apps/shaarli/default.nix
index 2e3386de6440..1a6ef3a90b7b 100644
--- a/pkgs/servers/web-apps/shaarli/default.nix
+++ b/pkgs/servers/web-apps/shaarli/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "doc" ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace index.php \
       --replace "new ConfigManager();" "new ConfigManager(getenv('SHAARLI_CONFIG'));"
   '';
diff --git a/pkgs/tools/X11/ckbcomp/default.nix b/pkgs/tools/X11/ckbcomp/default.nix
index c7bf1c45b11e..95ebbcdd0193 100644
--- a/pkgs/tools/X11/ckbcomp/default.nix
+++ b/pkgs/tools/X11/ckbcomp/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ perl ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Keyboard/ckbcomp --replace "/usr/share/X11/xkb" "${xkeyboard_config}/share/X11/xkb"
     substituteInPlace Keyboard/ckbcomp --replace "rules = 'xorg'" "rules = 'base'"
   '';
diff --git a/pkgs/tools/X11/nitrogen/default.nix b/pkgs/tools/X11/nitrogen/default.nix
index deefddf23cea..264315a84338 100644
--- a/pkgs/tools/X11/nitrogen/default.nix
+++ b/pkgs/tools/X11/nitrogen/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ glib gtkmm2 ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs data/icon-theme-installer
   '';
 
diff --git a/pkgs/tools/X11/sselp/default.nix b/pkgs/tools/X11/sselp/default.nix
index d22884270dd4..086d91e6e73a 100644
--- a/pkgs/tools/X11/sselp/default.nix
+++ b/pkgs/tools/X11/sselp/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libX11 ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "s@/usr/local@$out@g" config.mk
     sed -i "s@/usr/X11R6/include@${libX11}/include@g" config.mk
     sed -i "s@/usr/X11R6/lib@${libX11}/lib@g" config.mk
diff --git a/pkgs/tools/archivers/zip/default.nix b/pkgs/tools/archivers/zip/default.nix
index ab91cfc64834..08f296ec0aaf 100644
--- a/pkgs/tools/archivers/zip/default.nix
+++ b/pkgs/tools/archivers/zip/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     ];
     sha256 = "0sb3h3067pzf3a7mlxn1hikpcjrsvycjcnj9hl9b1c3ykcgvps7h";
   };
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace unix/Makefile --replace 'CC = cc' ""
   '';
 
diff --git a/pkgs/tools/audio/nanotts/default.nix b/pkgs/tools/audio/nanotts/default.nix
index d05fdf6c52c1..97209016a2e9 100644
--- a/pkgs/tools/audio/nanotts/default.nix
+++ b/pkgs/tools/audio/nanotts/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ autoconf automake libtool ];
   buildInputs = [ popt alsaLib ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace "src/main.cpp" --replace "/usr/share/pico/lang" "$out/share/lang"
     echo "" > update_build_version.sh
   '';
diff --git a/pkgs/tools/audio/patray/default.nix b/pkgs/tools/audio/patray/default.nix
index 5f86f1b88557..2194d54438a3 100644
--- a/pkgs/tools/audio/patray/default.nix
+++ b/pkgs/tools/audio/patray/default.nix
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "0vaapn2p4257m1d5nbnwnh252b7lhl00560gr9pqh2b7xqm1bh6g";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i '30i entry_points = { "console_scripts": [ "patray = patray.__main__:main" ] },' setup.py
     sed -i 's/production.txt/production.in/' setup.py
     sed -i '/pyside2/d' requirements/production.in
diff --git a/pkgs/tools/backup/rsnapshot/default.nix b/pkgs/tools/backup/rsnapshot/default.nix
index 7a903288c671..bf0c6e07ddec 100644
--- a/pkgs/tools/backup/rsnapshot/default.nix
+++ b/pkgs/tools/backup/rsnapshot/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--sysconfdir=/etc --prefix=/" ];
   makeFlags = [ "DESTDIR=$(out)" ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace "Makefile.in" --replace \
       "/usr/bin/pod2man" "${perl}/bin/pod2man"
   '';
diff --git a/pkgs/tools/backup/tarsnap/default.nix b/pkgs/tools/backup/tarsnap/default.nix
index 69c2869ae2b2..f5de7a799490 100644
--- a/pkgs/tools/backup/tarsnap/default.nix
+++ b/pkgs/tools/backup/tarsnap/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     configureFlags="--with-bash-completion-dir=$out/share/bash-completion/completions"
   '';
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile.in \
       --replace "command -p mv" "mv"
     substituteInPlace configure \
diff --git a/pkgs/tools/bluetooth/openobex/default.nix b/pkgs/tools/bluetooth/openobex/default.nix
index 831644bd4ac0..ca3fce0d50d4 100644
--- a/pkgs/tools/bluetooth/openobex/default.nix
+++ b/pkgs/tools/bluetooth/openobex/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--enable-apps" ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "s!/lib/udev!$out/lib/udev!" udev/CMakeLists.txt
     sed -i "/if ( PKGCONFIG_UDEV_FOUND )/,/endif ( PKGCONFIG_UDEV_FOUND )/d" udev/CMakeLists.txt
     '';
diff --git a/pkgs/tools/filesystems/dduper/default.nix b/pkgs/tools/filesystems/dduper/default.nix
index e7eecbf766ee..71597582a130 100644
--- a/pkgs/tools/filesystems/dduper/default.nix
+++ b/pkgs/tools/filesystems/dduper/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     py3
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./dduper --replace "/usr/sbin/btrfs.static" "${btrfsProgsPatched}/bin/btrfs"
   '';
 
diff --git a/pkgs/tools/filesystems/extundelete/default.nix b/pkgs/tools/filesystems/extundelete/default.nix
index 5992fd6a78e4..5e86390f39b8 100644
--- a/pkgs/tools/filesystems/extundelete/default.nix
+++ b/pkgs/tools/filesystems/extundelete/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
 
   # inode field i_dir_acl was repurposed as i_size_high in e2fsprogs 1.44,
   # breaking the build
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace src/insertionops.cc \
       --replace "Directory ACL:" "High 32 bits of size:" \
       --replace "inode.i_dir_acl" "inode.i_size_high"
diff --git a/pkgs/tools/filesystems/fsfs/default.nix b/pkgs/tools/filesystems/fsfs/default.nix
index 836b94dc7954..68a0d9fb6ce4 100644
--- a/pkgs/tools/filesystems/fsfs/default.nix
+++ b/pkgs/tools/filesystems/fsfs/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ fuse openssl ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's,CONFDIR=\(.*\),CONFDIR='$out/etc, \
       -e 's,USERCONFPREFIX=\(.*\),USERCONFPREFIX='$out/var/lib, Makefile \
       src/Makefile src/utils/Makefile
diff --git a/pkgs/tools/filesystems/gitfs/default.nix b/pkgs/tools/filesystems/gitfs/default.nix
index b5b1256a9b5e..f9ddef0aa6a5 100644
--- a/pkgs/tools/filesystems/gitfs/default.nix
+++ b/pkgs/tools/filesystems/gitfs/default.nix
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1jzwdwan8ndvp2lw6j7zbvg5k9rgf2d8dcxjrwc6bwyk59xdxn4p";
   };
 
-  patchPhase = ''
+  postPatch = ''
     # requirement checks are unnecessary at runtime
     echo > requirements.txt
 
diff --git a/pkgs/tools/filesystems/ubidump/default.nix b/pkgs/tools/filesystems/ubidump/default.nix
index bf141c8d94d7..a398cd671fab 100644
--- a/pkgs/tools/filesystems/ubidump/default.nix
+++ b/pkgs/tools/filesystems/ubidump/default.nix
@@ -16,7 +16,7 @@ python3.pkgs.buildPythonApplication rec {
 
   dontBuild = true;
 
-  patchPhase = ''
+  postPatch = ''
     sed -i '1s;^;#!${python3.interpreter}\n;' ubidump.py
     patchShebangs ubidump.py
   '';
diff --git a/pkgs/tools/graphics/dcraw/default.nix b/pkgs/tools/graphics/dcraw/default.nix
index 35657cf8fc53..6cfd5423393e 100644
--- a/pkgs/tools/graphics/dcraw/default.nix
+++ b/pkgs/tools/graphics/dcraw/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   # Jasper is disabled because the library is abandoned and has many
   # CVEs.
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace install \
       --replace 'prefix=/usr/local' 'prefix=$out' \
       --replace gcc '$CC' \
diff --git a/pkgs/tools/graphics/exiftags/default.nix b/pkgs/tools/graphics/exiftags/default.nix
index 6823f6bc20eb..7bee444abbfb 100644
--- a/pkgs/tools/graphics/exiftags/default.nix
+++ b/pkgs/tools/graphics/exiftags/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "194ifl6hybx2a5x8jhlh9i56k3qfc6p2l72z0ii1b7v0bzg48myr";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e s@/usr/local@$out@ Makefile
   '';
 
diff --git a/pkgs/tools/graphics/icoutils/default.nix b/pkgs/tools/graphics/icoutils/default.nix
index 07f605a4cbff..92f9854c4435 100644
--- a/pkgs/tools/graphics/icoutils/default.nix
+++ b/pkgs/tools/graphics/icoutils/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   # upgrades to a newer SDK.
   NIX_CFLAGS_COMPILE = lib.optional stdenv.isDarwin "-DTARGET_OS_IPHONE=0";
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs extresso/extresso
     patchShebangs extresso/extresso.in
     patchShebangs extresso/genresscript
diff --git a/pkgs/tools/graphics/pgf/default.nix b/pkgs/tools/graphics/pgf/default.nix
index 7cac5a8e21bd..36678466ef80 100644
--- a/pkgs/tools/graphics/pgf/default.nix
+++ b/pkgs/tools/graphics/pgf/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoconf automake ];
   buildInputs = [ libtool dos2unix libpgf freeimage doxygen ];
 
-  patchPhase = ''
+  postPatch = ''
       sed 1i'#include <inttypes.h>' -i src/PGF.cpp
       sed s/__int64/int64_t/g -i src/PGF.cpp
       rm include/FreeImage.h include/FreeImagePlus.h
diff --git a/pkgs/tools/graphics/pngnq/default.nix b/pkgs/tools/graphics/pngnq/default.nix
index 81f33c65af64..e9b080e92735 100644
--- a/pkgs/tools/graphics/pngnq/default.nix
+++ b/pkgs/tools/graphics/pngnq/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libpng zlib ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i '/png.h/a \#include <zlib.h>' src/rwpng.c
   '';
 
diff --git a/pkgs/tools/graphics/wkhtmltopdf/default.nix b/pkgs/tools/graphics/wkhtmltopdf/default.nix
index 7f1e40a695e4..ce80598f17d5 100644
--- a/pkgs/tools/graphics/wkhtmltopdf/default.nix
+++ b/pkgs/tools/graphics/wkhtmltopdf/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     qtwebkit qtsvg qtxmlpatterns
   ];
 
-  prePatch = ''
+  postPatch = ''
     for f in src/image/image.pro src/pdf/pdf.pro ; do
       substituteInPlace $f --replace '$(INSTALL_ROOT)' ""
     done
diff --git a/pkgs/tools/misc/automirror/default.nix b/pkgs/tools/misc/automirror/default.nix
index cc10c93b3f65..8ff7b009f348 100644
--- a/pkgs/tools/misc/automirror/default.nix
+++ b/pkgs/tools/misc/automirror/default.nix
@@ -11,12 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "1syyf7dcm8fbyw31cpgmacg80h7pg036dayaaf0svvdsk0hqlsch";
   };
 
-  patchPhase = "sed -i s#/usr##g Makefile";
-
   buildInputs = [ git ronn ];
 
   installFlags = [ "DESTDIR=$(out)" ];
 
+  postPatch = ''
+    sed -i s#/usr##g Makefile
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/schlomo/automirror";
     description = "Automatic Display Mirror";
diff --git a/pkgs/tools/misc/cpuminer/default.nix b/pkgs/tools/misc/cpuminer/default.nix
index 27bf0ec5374b..d1ef5ef22fac 100644
--- a/pkgs/tools/misc/cpuminer/default.nix
+++ b/pkgs/tools/misc/cpuminer/default.nix
@@ -17,12 +17,14 @@ stdenv.mkDerivation rec {
     sha256 = "0f44i0z8rid20c2hiyp92xq0q0mjj537r05sa6vdbc0nl0a5q40i";
   };
 
-  patchPhase = if stdenv.cc.isClang then "${perl}/bin/perl ./nomacro.pl" else null;
-
   buildInputs = [ curl jansson autoreconfHook ];
 
   configureFlags = [ "CFLAGS=-O3" ];
 
+  postPatch = lib.optionalString stdenv.cc.isClang ''
+    ${perl}/bin/perl ./nomacro.pl
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/pooler/cpuminer";
     description = "CPU miner for Litecoin and Bitcoin";
diff --git a/pkgs/tools/misc/dumptorrent/default.nix b/pkgs/tools/misc/dumptorrent/default.nix
index 12232c414fd3..0ec15ca366a8 100644
--- a/pkgs/tools/misc/dumptorrent/default.nix
+++ b/pkgs/tools/misc/dumptorrent/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
       sha256 = "073h03bmpfdy15qh37lvppayld2747i4acpyk0pm5nf2raiak0zm";
     };
 
-    patchPhase = ''
+    postPatch = ''
       substituteInPlace Makefile \
         --replace "gcc" "cc"
     '';
diff --git a/pkgs/tools/misc/foma/default.nix b/pkgs/tools/misc/foma/default.nix
index 5d82f699e7d8..f1efb0966785 100644
--- a/pkgs/tools/misc/foma/default.nix
+++ b/pkgs/tools/misc/foma/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     "AR:=$(AR)" # libtool is used for darwin
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace '-ltermcap' ' '
   '';
diff --git a/pkgs/tools/misc/fsmark/default.nix b/pkgs/tools/misc/fsmark/default.nix
index 1a21156e6403..933900787a97 100644
--- a/pkgs/tools/misc/fsmark/default.nix
+++ b/pkgs/tools/misc/fsmark/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "15f8clcz49qsfijdmcz165ysp8v4ybsm57d3dxhhlnq1bp1i9w33";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i Makefile -e 's/-static //'
   '';
 
diff --git a/pkgs/tools/misc/heatseeker/default.nix b/pkgs/tools/misc/heatseeker/default.nix
index 5f8c15253aaa..bc91dfbeef55 100644
--- a/pkgs/tools/misc/heatseeker/default.nix
+++ b/pkgs/tools/misc/heatseeker/default.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
   # https://github.com/rschmitt/heatseeker/issues/42
   # I've suggested using `/usr/bin/env stty`, but doing that isn't quite as simple
   # as a substitution, and this works since we have the path to coreutils stty.
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace src/screen/unix.rs --replace "/bin/stty" "${coreutils}/bin/stty"
   '';
 
diff --git a/pkgs/tools/misc/pal/default.nix b/pkgs/tools/misc/pal/default.nix
index c37325170ace..4e0a9e4186b8 100644
--- a/pkgs/tools/misc/pal/default.nix
+++ b/pkgs/tools/misc/pal/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "072mahxvd7lcvrayl32y589w4v3vh7bmlcnhiksjylknpsvhqiyf";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's/-o root//' -e 's,ESTDIR}/etc,ESTDIR}'$out/etc, src/Makefile
     sed -i -e 's,/etc/pal\.conf,'$out/etc/pal.conf, src/input.c
   '';
diff --git a/pkgs/tools/misc/poweralertd/default.nix b/pkgs/tools/misc/poweralertd/default.nix
index 4121b0712bd7..58d54f5707ba 100644
--- a/pkgs/tools/misc/poweralertd/default.nix
+++ b/pkgs/tools/misc/poweralertd/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "19rw9q4pcqw56nmzjfglfikzx5wwjl4n08awwdhg0jy1k0bm3dvp";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace meson.build --replace "systemd.get_pkgconfig_variable('systemduserunitdir')" "'${placeholder "out"}/lib/systemd/user'"
   '';
 
diff --git a/pkgs/tools/misc/q-text-as-data/default.nix b/pkgs/tools/misc/q-text-as-data/default.nix
index 69d11ab34589..f4e9158a8bc1 100644
--- a/pkgs/tools/misc/q-text-as-data/default.nix
+++ b/pkgs/tools/misc/q-text-as-data/default.nix
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication rec {
 
   doCheck = false;
 
-  patchPhase = ''
+  postPatch = ''
     # remove broken symlink
     rm bin/qtextasdata.py
 
diff --git a/pkgs/tools/misc/vorbisgain/default.nix b/pkgs/tools/misc/vorbisgain/default.nix
index b0b4e5e34e12..6d388fbd0379 100644
--- a/pkgs/tools/misc/vorbisgain/default.nix
+++ b/pkgs/tools/misc/vorbisgain/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libogg libvorbis ];
 
-  patchPhase = ''
+  postPatch = ''
     chmod -v +x configure
     configureFlags="--mandir=$out/share/man"
   '';
diff --git a/pkgs/tools/misc/xfstests/default.nix b/pkgs/tools/misc/xfstests/default.nix
index a35b57626110..6053ba586750 100644
--- a/pkgs/tools/misc/xfstests/default.nix
+++ b/pkgs/tools/misc/xfstests/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
   hardeningDisable = [ "format" ];
   enableParallelBuilding = true;
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace "cp include/install-sh ." "cp -f include/install-sh ."
 
diff --git a/pkgs/tools/networking/aircrack-ng/default.nix b/pkgs/tools/networking/aircrack-ng/default.nix
index b4cab28e3ebd..543ac4278794 100644
--- a/pkgs/tools/networking/aircrack-ng/default.nix
+++ b/pkgs/tools/networking/aircrack-ng/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config makeWrapper autoreconfHook ];
   buildInputs = [ libpcap openssl zlib libnl iw ethtool pciutils ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -e 's@/usr/local/bin@'${wirelesstools}@ -i lib/osdep/linux.c
   '';
 
diff --git a/pkgs/tools/networking/argus/default.nix b/pkgs/tools/networking/argus/default.nix
index bbb9d2201447..273e2ce6f979 100644
--- a/pkgs/tools/networking/argus/default.nix
+++ b/pkgs/tools/networking/argus/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ libpcap cyrus_sasl tcp_wrappers ];
   propagatedBuildInputs = [ procps which wget lsof net-snmp ];
 
-  patchPhase = ''
+  postPatch = ''
      substituteInPlace events/argus-extip.pl \
        --subst-var-by PERLBIN ${perl}/bin/perl
     substituteInPlace events/argus-lsof.pl \
diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
index acda428875e7..f6e4038e1ca2 100644
--- a/pkgs/tools/networking/globalprotect-openconnect/default.nix
+++ b/pkgs/tools/networking/globalprotect-openconnect/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openconnect qtwebsockets qtwebengine ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace GPService/gpservice.h \
       --replace /usr/local/bin/openconnect ${openconnect}/bin/openconnect;
     substituteInPlace GPClient/settingsdialog.ui \
diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
index 4c91fb9096b6..faac0ada23c6 100644
--- a/pkgs/tools/networking/imapsync/default.nix
+++ b/pkgs/tools/networking/imapsync/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "1axacjw2wyaphczfw3kfmi5cl83fyr8nb207nks40fxkbs8q5dlr";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e s@/usr@$out@ Makefile
   '';
 
diff --git a/pkgs/tools/networking/iodine/default.nix b/pkgs/tools/networking/iodine/default.nix
index 226cfb9ce8ef..671f438e87b4 100644
--- a/pkgs/tools/networking/iodine/default.nix
+++ b/pkgs/tools/networking/iodine/default.nix
@@ -13,12 +13,14 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib ];
 
-  patchPhase = ''sed -i "s,/sbin/route,${nettools}/bin/route," src/tun.c'';
-
   NIX_CFLAGS_COMPILE = "-DIFCONFIGPATH=\"${nettools}/bin/\"";
 
   installFlags = [ "prefix=\${out}" ];
 
+  postPatch = ''
+    sed -i "s,/sbin/route,${nettools}/bin/route," src/tun.c
+  '';
+
   passthru.tests = {
     inherit (nixosTests) iodine;
   };
diff --git a/pkgs/tools/networking/ipgrep/default.nix b/pkgs/tools/networking/ipgrep/default.nix
index d1f5316c27b4..30325c5dab3e 100644
--- a/pkgs/tools/networking/ipgrep/default.nix
+++ b/pkgs/tools/networking/ipgrep/default.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-NrhcUFQM+L66KaDRRpAoC+z5s54a+1fqEepTRXVZ5Qs=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     mkdir -p ${pname}
     substituteInPlace setup.py \
       --replace "'scripts': []" "'scripts': { '${pname}.py' }"
diff --git a/pkgs/tools/networking/memtier-benchmark/default.nix b/pkgs/tools/networking/memtier-benchmark/default.nix
index 0fe128ad13cb..5a5336785adb 100644
--- a/pkgs/tools/networking/memtier-benchmark/default.nix
+++ b/pkgs/tools/networking/memtier-benchmark/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "0m2qnnc71qpdj8w421bxn0zxz6ddvzy7b0n19jvyncnzvk1ff0sq";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./configure.ac \
       --replace '1.2.8' '${version}'
   '';
diff --git a/pkgs/tools/networking/minio-client/default.nix b/pkgs/tools/networking/minio-client/default.nix
index 9ca4dfa27b3b..86c5518f5ac6 100644
--- a/pkgs/tools/networking/minio-client/default.nix
+++ b/pkgs/tools/networking/minio-client/default.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i "s/Version.*/Version = \"${version}\"/g" cmd/build-constants.go
     sed -i "s/ReleaseTag.*/ReleaseTag = \"RELEASE.${version}\"/g" cmd/build-constants.go
     sed -i "s/CommitID.*/CommitID = \"${src.rev}\"/g" cmd/build-constants.go
diff --git a/pkgs/tools/networking/nettee/default.nix b/pkgs/tools/networking/nettee/default.nix
index c5cbcb19a971..774df13e8023 100644
--- a/pkgs/tools/networking/nettee/default.nix
+++ b/pkgs/tools/networking/nettee/default.nix
@@ -23,7 +23,7 @@ in stdenv.mkDerivation {
 
   outputs = [ "bin" "man" "doc" "out" ];
 
-  patchPhase = ''
+  postPatch = ''
     # h_addr field was removed
     sed -e '1 i #define h_addr h_addr_list[0]' \
         -i nettee.c
diff --git a/pkgs/tools/networking/s4cmd/default.nix b/pkgs/tools/networking/s4cmd/default.nix
index 95dc02cb5cd4..19c032641a7f 100644
--- a/pkgs/tools/networking/s4cmd/default.nix
+++ b/pkgs/tools/networking/s4cmd/default.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication rec {
 
   # The upstream package tries to install some bash shell completion scripts in /etc.
   # Setuptools is bugged and doesn't handle --prefix properly: https://github.com/pypa/setuptools/issues/130
-  patchPhase = ''
+  postPatch = ''
     sed -i '/ data_files=/d' setup.py
     sed -i 's|os.chmod("/etc.*|pass|' setup.py
   '';
diff --git a/pkgs/tools/networking/snabb/default.nix b/pkgs/tools/networking/snabb/default.nix
index affe6577eb80..d315ff0f12ad 100644
--- a/pkgs/tools/networking/snabb/default.nix
+++ b/pkgs/tools/networking/snabb/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = [ "-Wno-error=stringop-truncation" ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs .
 
     # some hardcodeism
diff --git a/pkgs/tools/networking/tinyfecvpn/default.nix b/pkgs/tools/networking/tinyfecvpn/default.nix
index 4b283a5eccd8..cad52fc87be4 100644
--- a/pkgs/tools/networking/tinyfecvpn/default.nix
+++ b/pkgs/tools/networking/tinyfecvpn/default.nix
@@ -15,10 +15,8 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   nativeBuildInputs = [ pkg-config ];
 
-  patchPhase = ''
-    runHook prePatch
+  postPatch = ''
     find . -type f -name "makefile" -exec sed "s/ -static/ -g/g" -i \{\} \;
-    runHook postPatch
   '';
 
   installPhase = ''
diff --git a/pkgs/tools/networking/wrk2/default.nix b/pkgs/tools/networking/wrk2/default.nix
index 0cf40b87f5aa..ae781be256ca 100644
--- a/pkgs/tools/networking/wrk2/default.nix
+++ b/pkgs/tools/networking/wrk2/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ luajit openssl zlib ];
 
-  patchPhase = ''
+  postPatch = ''
     rm -rf deps/luajit && mkdir deps/luajit
 
     substituteInPlace ./Makefile \
diff --git a/pkgs/tools/package-management/dpkg/default.nix b/pkgs/tools/package-management/dpkg/default.nix
index f92a7b23280f..7a2dcef199ef 100644
--- a/pkgs/tools/package-management/dpkg/default.nix
+++ b/pkgs/tools/package-management/dpkg/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs .
 
     # Dpkg commands sometimes calls out to shell commands
diff --git a/pkgs/tools/security/chrome-token-signing/default.nix b/pkgs/tools/security/chrome-token-signing/default.nix
index 18104aa7710d..f3e21d9c51b5 100644
--- a/pkgs/tools/security/chrome-token-signing/default.nix
+++ b/pkgs/tools/security/chrome-token-signing/default.nix
@@ -14,7 +14,7 @@ mkDerivation rec {
   buildInputs = [ qmake pcsclite pkg-config ];
   dontUseQmakeConfigure = true;
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace host-linux/ee.ria.esteid.json --replace /usr $out
     # TODO: macos
     substituteInPlace host-shared/PKCS11Path.cpp \
diff --git a/pkgs/tools/security/crowbar/default.nix b/pkgs/tools/security/crowbar/default.nix
index e58f77457de2..72b121dd23b6 100644
--- a/pkgs/tools/security/crowbar/default.nix
+++ b/pkgs/tools/security/crowbar/default.nix
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = [ python3Packages.paramiko ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's,/usr/bin/xfreerdp,${freerdp}/bin/xfreerdp,g' lib/main.py
     sed -i 's,/usr/bin/vncviewer,${tigervnc}/bin/vncviewer,g' lib/main.py
     sed -i 's,/usr/sbin/openvpn,${openvpn}/bin/openvpn,g' lib/main.py
diff --git a/pkgs/tools/security/pass/extensions/otp.nix b/pkgs/tools/security/pass/extensions/otp.nix
index 15f075ccec40..e2a5f0a36e23 100644
--- a/pkgs/tools/security/pass/extensions/otp.nix
+++ b/pkgs/tools/security/pass/extensions/otp.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's|OATH=\$(which oathtool)|OATH=${oath-toolkit}/bin/oathtool|' otp.bash
   '';
 
diff --git a/pkgs/tools/security/passff-host/default.nix b/pkgs/tools/security/passff-host/default.nix
index 4eb615b79032..7b16abdc8faf 100644
--- a/pkgs/tools/security/passff-host/default.nix
+++ b/pkgs/tools/security/passff-host/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ python3 ];
   makeFlags = [ "VERSION=${version}" ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's#COMMAND = "pass"#COMMAND = "${pass}/bin/pass"#' src/passff.py
   '';
 
diff --git a/pkgs/tools/security/pius/default.nix b/pkgs/tools/security/pius/default.nix
index 3612caa196c2..7231aeb29a01 100644
--- a/pkgs/tools/security/pius/default.nix
+++ b/pkgs/tools/security/pius/default.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication {
     sha256 = "0l87dx7n6iwy8alxnhvval8h1kl4da6a59hsilbi65c6bpj4dh3y";
   };
 
-  patchPhase = ''
+  postPatch = ''
     for file in libpius/constants.py pius-keyring-mgr; do
       sed -i "$file" -E -e's|/usr/bin/gpg2?|${gnupg}/bin/gpg|g'
     done
diff --git a/pkgs/tools/security/radamsa/default.nix b/pkgs/tools/security/radamsa/default.nix
index c8b084e1e312..03bfa1ef92de 100644
--- a/pkgs/tools/security/radamsa/default.nix
+++ b/pkgs/tools/security/radamsa/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     sha256 = "0mi1mwvfnlpblrbmp0rcyf5p74m771z6nrbsly6cajyn4mlpmbaq";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./tests/bd.sh  \
       --replace "/bin/echo" echo
 
diff --git a/pkgs/tools/security/rarcrack/default.nix b/pkgs/tools/security/rarcrack/default.nix
index 3745a9520f1c..1f138476f6f4 100644
--- a/pkgs/tools/security/rarcrack/default.nix
+++ b/pkgs/tools/security/rarcrack/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
   buildFlags = lib.optional stdenv.cc.isClang "CC=clang";
   installFlags = [ "PREFIX=\${out}" ];
 
-  patchPhase = ''
+  postPatch = ''
    substituteInPlace rarcrack.c --replace "file -i" "${file}/bin/file -i"
   '';
 
diff --git a/pkgs/tools/security/scrypt/default.nix b/pkgs/tools/security/scrypt/default.nix
index 5a3ab9cb68b4..0075f94729c6 100644
--- a/pkgs/tools/security/scrypt/default.nix
+++ b/pkgs/tools/security/scrypt/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ getconf ];
 
-  patchPhase = ''
+  postPatch = ''
     for f in Makefile.in autotools/Makefile.am libcperciva/cpusupport/Build/cpusupport.sh configure ; do
       substituteInPlace $f --replace "command -p " ""
     done
diff --git a/pkgs/tools/system/dog/default.nix b/pkgs/tools/system/dog/default.nix
index 4073034a9b92..5056e360fcbd 100644
--- a/pkgs/tools/system/dog/default.nix
+++ b/pkgs/tools/system/dog/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "3ef25907ec5d1dfb0df94c9388c020b593fbe162d7aaa9bd08f35d2a125af056";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace "gcc" "cc"
   '';
diff --git a/pkgs/tools/system/gt5/default.nix b/pkgs/tools/system/gt5/default.nix
index 15b658c9916b..a60b861663a7 100644
--- a/pkgs/tools/system/gt5/default.nix
+++ b/pkgs/tools/system/gt5/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0gm0gzyp4d9rxqddbaskbz5zvmlhyr4nyb5x9g7x4abyyxqjlnkq";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed 's/-o root -g root//' -i Makefile
   '';
 
diff --git a/pkgs/tools/system/ts/default.nix b/pkgs/tools/system/ts/default.nix
index df19955b6076..7f4d6aadbf5a 100644
--- a/pkgs/tools/system/ts/default.nix
+++ b/pkgs/tools/system/ts/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
 
   installPhase=''make install "PREFIX=$out"'';
 
-  patchPhase = ''
+  postPatch = ''
     sed -i s,/usr/sbin/sendmail,${sendmailPath}, mail.c ts.1
   '';
 
diff --git a/pkgs/tools/system/vbetool/default.nix b/pkgs/tools/system/vbetool/default.nix
index ebdeae60c386..5c8fed1b0eb3 100644
--- a/pkgs/tools/system/vbetool/default.nix
+++ b/pkgs/tools/system/vbetool/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ pciutils libx86 zlib ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile.in --replace '$(libdir)/libpci.a' ""
   '';
 
diff --git a/pkgs/tools/text/grip-search/default.nix b/pkgs/tools/text/grip-search/default.nix
index 57f0139dbc98..7f3e8bf6806f 100644
--- a/pkgs/tools/text/grip-search/default.nix
+++ b/pkgs/tools/text/grip-search/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ boost ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace src/general/config.h --replace "CUSTOM-BUILD" "${version}"
   '';
 
diff --git a/pkgs/tools/text/multitran/data/default.nix b/pkgs/tools/text/multitran/data/default.nix
index bfc148df782b..81071c6dd959 100644
--- a/pkgs/tools/text/multitran/data/default.nix
+++ b/pkgs/tools/text/multitran/data/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
       sha256 = "9c2ff5027c2fe72b0cdf056311cd7543f447feb02b455982f20d4a3966b7828c";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's@\$(DESTDIR)/usr@'$out'@' Makefile
   '';
 
diff --git a/pkgs/tools/text/multitran/libbtree/default.nix b/pkgs/tools/text/multitran/libbtree/default.nix
index 91c4bb0ea7f8..8c8835ca2dbd 100644
--- a/pkgs/tools/text/multitran/libbtree/default.nix
+++ b/pkgs/tools/text/multitran/libbtree/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     url = "mirror://sourceforge/multitran/libbtree-${version}.tar.bz2";
     sha256 = "34a584e45058950337ff9342693b6739b52c3ce17e66440526c4bd6f9575802c";
   };
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's@\$(DESTDIR)/usr@'$out'@' src/Makefile;
   '';
 
diff --git a/pkgs/tools/text/multitran/libfacet/default.nix b/pkgs/tools/text/multitran/libfacet/default.nix
index 0e6dd0d6e652..ce2eeaf6dbea 100644
--- a/pkgs/tools/text/multitran/libfacet/default.nix
+++ b/pkgs/tools/text/multitran/libfacet/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libmtsupport ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's@\$(DESTDIR)/usr@'$out'@' \
       -e 's@/usr/include/mt/support@${libmtsupport}/include/mt/support@' \
       src/Makefile;
diff --git a/pkgs/tools/text/multitran/libmtquery/default.nix b/pkgs/tools/text/multitran/libmtquery/default.nix
index 5cc8e724e71f..d32a3a7b0998 100644
--- a/pkgs/tools/text/multitran/libmtquery/default.nix
+++ b/pkgs/tools/text/multitran/libmtquery/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = "-lbtree";
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's@\$(DESTDIR)/usr@'$out'@' \
       -e 's@/usr/include/mt/support@${libmtsupport}/include/mt/support@' \
       -e 's@/usr/include/btree@${libbtree}/include/btree@' \
diff --git a/pkgs/tools/text/multitran/libmtsupport/default.nix b/pkgs/tools/text/multitran/libmtsupport/default.nix
index 454709b8eb79..9047c9893759 100644
--- a/pkgs/tools/text/multitran/libmtsupport/default.nix
+++ b/pkgs/tools/text/multitran/libmtsupport/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     url = "mirror://sourceforge/multitran/libmtsupport-${version}.tar.bz2";
     sha256 = "481f0f1ec15d7274f1e4eb93e7d060df10a181efd037eeff5e8056d283a9298b";
   };
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's@\$(DESTDIR)/usr@'$out'@' src/Makefile;
   '';
 
diff --git a/pkgs/tools/text/multitran/mtutils/default.nix b/pkgs/tools/text/multitran/mtutils/default.nix
index 2428caada5b8..e0b291521f05 100644
--- a/pkgs/tools/text/multitran/mtutils/default.nix
+++ b/pkgs/tools/text/multitran/mtutils/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libmtsupport libfacet libbtree libmtquery help2man ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's@\$(DESTDIR)/usr@'$out'@' \
       -e 's@/usr/include/mt/support@${libmtsupport}/include/mt/support@' \
       -e 's@/usr/include/btree@${libbtree}/include/btree@' \
diff --git a/pkgs/tools/text/num-utils/default.nix b/pkgs/tools/text/num-utils/default.nix
index 14784a4e8cfc..d8fb89b8d34f 100644
--- a/pkgs/tools/text/num-utils/default.nix
+++ b/pkgs/tools/text/num-utils/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ perl ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile --replace "-o 0 -g 0" "" --replace "\$(RPMDIR)" ""
   '';
   makeFlags = [
diff --git a/pkgs/tools/text/podiff/default.nix b/pkgs/tools/text/podiff/default.nix
index 2078c75f1362..6349efe572ec 100644
--- a/pkgs/tools/text/podiff/default.nix
+++ b/pkgs/tools/text/podiff/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
     sha256 = "sha256-7fpix+GkXsfpRgnkHtk1iXF6ILHri7BtUhNPK6sDQFA=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     sed "s#PREFIX=/usr#PREFIX=$out#g" -i Makefile
     mkdir -p $out/bin
     mkdir -p $out/share/man/man1
diff --git a/pkgs/tools/text/xidel/default.nix b/pkgs/tools/text/xidel/default.nix
index 9865c302f985..fd914d2f2a88 100644
--- a/pkgs/tools/text/xidel/default.nix
+++ b/pkgs/tools/text/xidel/default.nix
@@ -40,7 +40,7 @@ in stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = [ "-lcrypto" ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs \
       build.sh \
       tests/test.sh \
diff --git a/pkgs/tools/wayland/wl-color-picker/default.nix b/pkgs/tools/wayland/wl-color-picker/default.nix
index 9fcbc76bff28..7dfe1aca8aea 100644
--- a/pkgs/tools/wayland/wl-color-picker/default.nix
+++ b/pkgs/tools/wayland/wl-color-picker/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ bash ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace 'which' 'ls' \
       --replace 'grim' "${grim}/bin/grim" \
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ec824da91468..8ba051fbc858 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1180,7 +1180,7 @@ let
       sha256 = "7996e1a42c51216003ccf03c4b5250286b4c55684257971851f5ece9161dc7dd";
     };
     propagatedBuildInputs = [ pkgs.openssl IPCRun3 ];
-    patchPhase = ''
+    postPatch = ''
       sed -i 's|my $openssl_bin = "openssl";|my $openssl_bin = "${pkgs.openssl}/bin/openssl";|' lib/Authen/ModAuthPubTkt.pm
       # -dss1 doesn't exist for dgst in openssl 1.1, -sha1 can also handle DSA keys now
       sed -i 's|-dss1|-sha1|' lib/Authen/ModAuthPubTkt.pm
@@ -5641,7 +5641,7 @@ let
       sha256 = "1ylrj6g1sccnyd5k0dq3xl3l40y1jgcbpcb3jnjj5hknv3hv54gl";
     };
     # for some reason, parsing /etc/localtime does not work anymore - make sure that the fallback "/bin/date +%Z" will work
-    patchPhase = ''
+    postPatch = ''
       sed -i "s#/bin/date#${pkgs.coreutils}/bin/date#" lib/Date/Manip/TZ.pm
     '';
     doCheck = !stdenv.isi686; # build freezes during tests on i686
@@ -10533,7 +10533,7 @@ let
       sha256 = "1iyp2fd6j75cn1xvcwl2lxr8qpjxssy2360cyqn6g3kzd1fzdyxw";
     };
 
-    patchPhase = ''
+    postPatch = ''
       sed -i "s#/usr/include/tidyp#${pkgs.tidyp}/include/tidyp#" Makefile.PL
       sed -i "s#/usr/lib#${pkgs.tidyp}/lib#" Makefile.PL
     '';
@@ -16166,7 +16166,9 @@ let
     };
     perlPreHook = lib.optionalString stdenv.isi686 "export LD=$CC"; # fix undefined reference to `__stack_chk_fail_local'
     # Makefile.PL in this package uses which to find pkg-config -- make it use path instead
-    patchPhase = ''sed -ie 's/`which pkg-config`/"pkg-config"/' Makefile.PL'';
+    postPatch = ''
+      sed -ie 's/`which pkg-config`/"pkg-config"/' Makefile.PL
+    '';
     doCheck = false; # The main test performs network access
     nativeBuildInputs = [ pkgs.pkg-config ];
     propagatedBuildInputs = [ pkgs.libdiscid ];
@@ -16846,7 +16848,7 @@ let
       sha256 = "88a9b2df69e769e5855a408b19f61915b82e8fe070ab5cf4d525dd3b8bbe31c1";
     };
     propagatedBuildInputs = [ pkgs.openssl ];
-    patchPhase = ''
+    postPatch = ''
       sed -i 's|$scp = "scp";|$scp = "${pkgs.openssh}/bin/scp";|' SCP.pm
     '';
     meta = {
@@ -16879,7 +16881,7 @@ let
       sha256 = "b7395081314f26f3b93c857d65e9c80a04a63709df698583f22a360ffce7e178";
     };
     propagatedBuildInputs = [ pkgs.openssl ];
-    patchPhase = ''
+    postPatch = ''
       sed -i "s|$ssh_cmd = 'ssh'|$ssh_cmd = '${pkgs.openssh}/bin/ssh'|" lib/Net/SFTP/Foreign/Backend/Unix.pm
     '';
     meta = {
@@ -16988,7 +16990,7 @@ let
       sha256 = "7c71c7c3cbe953234dfe25bcc1ad7edb0e1f5a0578601f5523bc6070262a3817";
     };
     propagatedBuildInputs = [ pkgs.openssl ];
-    patchPhase = ''
+    postPatch = ''
       sed -i 's|$ssh = "ssh";|$ssh = "${pkgs.openssh}/bin/ssh";|' SSH.pm
     '';
     meta = {
@@ -17947,7 +17949,7 @@ let
       url = "mirror://cpan/authors/id/E/ET/ETJ/PDL-2.025.tar.gz";
       sha256 = "1mlab95ij5a4q5pkrmgfas8x46cms2vqwzyjvaajsxr7mmz1cnhv";
     };
-    patchPhase = ''
+    postPatch = ''
       substituteInPlace perldl.conf \
         --replace 'POSIX_THREADS_LIBS => undef' 'POSIX_THREADS_LIBS => "-L${pkgs.glibc.dev}/lib"' \
         --replace 'POSIX_THREADS_INC  => undef' 'POSIX_THREADS_INC  => "-I${pkgs.glibc.dev}/include"' \
@@ -25228,7 +25230,9 @@ let
     };
     buildInputs = [ pkgs.xorg.libXext pkgs.xorg.libXScrnSaver pkgs.xorg.libX11 ];
     propagatedBuildInputs = [ InlineC ];
-    patchPhase = "sed -ie 's,-L/usr/X11R6/lib/,-L${pkgs.xorg.libX11.out}/lib/ -L${pkgs.xorg.libXext.out}/lib/ -L${pkgs.xorg.libXScrnSaver}/lib/,' IdleTime.pm";
+    postPatch = ''
+      sed -ie 's,-L/usr/X11R6/lib/,-L${pkgs.xorg.libX11.out}/lib/ -L${pkgs.xorg.libXext.out}/lib/ -L${pkgs.xorg.libXScrnSaver}/lib/,' IdleTime.pm
+    '';
     meta = {
       description = "Get the idle time of X11";
     };
