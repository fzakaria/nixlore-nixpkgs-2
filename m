From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs/treewide: Remove ignored defaults of package arguments
Date: Fri, 23 Jul 2021 20:29:48 +0000
Message-ID: <131271.patch.17db5e42f5d2@nixpkgs.nixlore.dev>
In-Reply-To: <131271@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271/commits/17db5e42f5d2802eaa1143d84480f300f6528d56
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pattern of using `attr ? null` for optional dependencies is pointless,
because these attributes always exist in nixpkgs, meaning they override
the default value.

And for platforms that don't support some attribute, that is indicated
with an evaluation error, not with the attribute not existing.

So this commit removes all these patterns. This means that now only
attributes that _don't_ exist in nixpkgs have a default value, like
`enableGUI` or similar configuration flags, which can notably be changed
with `.override`.
---
 .../audio/audio-recorder/default.nix          |   2 +-
 pkgs/applications/audio/axoloti/libusb1.nix   |   2 +-
 pkgs/applications/audio/carla/default.nix     |   6 +-
 pkgs/applications/audio/cmus/default.nix      |  48 ++---
 pkgs/applications/audio/csound/default.nix    |  20 +-
 pkgs/applications/audio/deadbeef/default.nix  |  42 ++---
 pkgs/applications/audio/fmit/default.nix      |   6 +-
 pkgs/applications/audio/librespot/default.nix |   4 +-
 pkgs/applications/audio/lmms/default.nix      |   8 +-
 pkgs/applications/audio/ncmpcpp/default.nix   |   4 +-
 pkgs/applications/audio/ncspot/default.nix    |   8 +-
 .../audio/pulseaudio-dlna/default.nix         |  12 +-
 pkgs/applications/audio/quodlibet/default.nix |   4 +-
 .../applications/audio/rosegarden/default.nix |   2 +-
 pkgs/applications/blockchains/bitcoin-abc.nix |   2 +-
 .../blockchains/bitcoin-classic.nix           |   2 +-
 .../applications/blockchains/bitcoin-gold.nix |   6 +-
 .../blockchains/bitcoin-unlimited.nix         |   2 +-
 pkgs/applications/blockchains/bitcoin.nix     |   6 +-
 pkgs/applications/blockchains/digibyte.nix    |   6 +-
 pkgs/applications/blockchains/elements.nix    |   6 +-
 pkgs/applications/blockchains/pivx.nix        |   4 +-
 pkgs/applications/blockchains/vertcoin.nix    |   6 +-
 .../editors/code-browser/default.nix          |   2 +-
 pkgs/applications/editors/eclipse/default.nix |   2 +-
 pkgs/applications/editors/emacs/generic.nix   |  12 +-
 pkgs/applications/editors/nano/default.nix    |   2 +-
 pkgs/applications/editors/texmacs/darwin.nix  |   8 +-
 pkgs/applications/editors/texmacs/default.nix |  10 +-
 pkgs/applications/editors/vim/macvim.nix      |   2 +-
 pkgs/applications/editors/vis/default.nix     |   2 +-
 .../graphics/drawpile/default.nix             |   2 +-
 .../graphics/image_optim/default.nix          |  22 +--
 .../graphics/mandelbulber/default.nix         |   4 +-
 pkgs/applications/graphics/rx/default.nix     |   4 +-
 pkgs/applications/graphics/sane/frontends.nix |   2 +-
 pkgs/applications/graphics/sane/xsane.nix     |   4 +-
 pkgs/applications/kde/okular.nix              |   2 +-
 pkgs/applications/misc/audio/sox/default.nix  |  24 +--
 pkgs/applications/misc/bemenu/default.nix     |   6 +-
 pkgs/applications/misc/diff-pdf/default.nix   |   2 +-
 pkgs/applications/misc/gcalcli/default.nix    |   2 +-
 pkgs/applications/misc/memo/default.nix       |   2 +-
 pkgs/applications/misc/onboard/default.nix    |   2 +-
 pkgs/applications/misc/vifm/default.nix       |   2 +-
 pkgs/applications/misc/xpdf/default.nix       |   4 +-
 .../networking/browsers/chromium/common.nix   |   8 +-
 .../networking/browsers/elinks/default.nix    |   6 +-
 .../browsers/google-chrome/default.nix        |   2 +-
 .../networking/browsers/lynx/default.nix      |   2 +-
 .../browsers/qutebrowser/default.nix          |   2 +-
 .../networking/browsers/w3m/default.nix       |   8 +-
 .../instant-messengers/centerim/default.nix   |   2 +-
 .../instant-messengers/pidgin/default.nix     |   8 +-
 .../instant-messengers/profanity/default.nix  |  12 +-
 .../instant-messengers/teamspeak/client.nix   |   2 +-
 .../instant-messengers/zoom-us/default.nix    |   2 +-
 .../mailreaders/astroid/default.nix           |   2 +-
 .../networking/mailreaders/mutt/default.nix   |  12 +-
 .../mailreaders/sylpheed/default.nix          |   2 +-
 .../applications/networking/msmtp/default.nix |   4 +-
 .../networking/p2p/qbittorrent/default.nix    |   4 +-
 .../networking/p2p/tremc/default.nix          |   6 +-
 .../networking/sniffers/wireshark/default.nix |   2 +-
 .../networking/sync/rsync/default.nix         |  10 +-
 .../office/libreoffice/default.nix            |   6 +-
 pkgs/applications/radio/dsd/default.nix       |   2 +-
 .../science/biology/samtools/default.nix      |   2 +-
 .../science/chemistry/gwyddion/default.nix    |  24 +--
 .../science/electronics/openems/default.nix   |   8 +-
 .../science/logic/coq/default.nix             |   2 +-
 .../machine-learning/shogun/default.nix       |   4 +-
 .../science/math/maxima/default.nix           |   2 +-
 .../science/misc/openmvg/default.nix          |  10 +-
 .../version-management/pijul/default.nix      |   2 +-
 pkgs/applications/video/aegisub/default.nix   |  12 +-
 pkgs/applications/video/dvdstyler/default.nix |   8 +-
 pkgs/applications/video/handbrake/default.nix |  32 ++--
 pkgs/applications/video/kodi/unwrapped.nix    |   2 +-
 .../applications/video/mkvtoolnix/default.nix |   6 +-
 pkgs/applications/video/mplayer/default.nix   |  52 +++---
 pkgs/applications/video/mpv/default.nix       |  84 ++++-----
 .../virtualization/8086tiny/default.nix       |   4 +-
 .../virtualization/OVMF/default.nix           |   2 +-
 .../virtualization/virt-manager/default.nix   |   2 +-
 .../virtualization/virt-viewer/default.nix    |   2 +-
 .../virtualization/virtualbox/default.nix     |  10 +-
 pkgs/applications/virtualization/xen/4.10.nix |   2 +-
 .../window-managers/cage/default.nix          |   2 +-
 .../window-managers/weston/default.nix        |   6 +-
 .../bintools-wrapper/default.nix              |   4 +-
 pkgs/build-support/cc-wrapper/default.nix     |  12 +-
 pkgs/build-support/fetchsvn/default.nix       |   2 +-
 .../arduino/arduino-core/default.nix          |   2 +-
 pkgs/development/compilers/fpc/lazarus.nix    |   2 +-
 pkgs/development/compilers/gcc/10/default.nix |  16 +-
 pkgs/development/compilers/gcc/11/default.nix |  16 +-
 .../development/compilers/gcc/4.8/default.nix |  24 +--
 .../development/compilers/gcc/4.9/default.nix |  24 +--
 pkgs/development/compilers/gcc/6/default.nix  |  26 +--
 pkgs/development/compilers/gcc/7/default.nix  |  14 +-
 pkgs/development/compilers/gcc/8/default.nix  |  14 +-
 pkgs/development/compilers/gcc/9/default.nix  |  16 +-
 pkgs/development/compilers/gerbil/build.nix   |   2 +-
 pkgs/development/compilers/ghc/8.10.4.nix     |   4 +-
 pkgs/development/compilers/ghc/8.8.4.nix      |   4 +-
 pkgs/development/compilers/ghc/9.0.1.nix      |   6 +-
 pkgs/development/compilers/ghc/head.nix       |   4 +-
 .../development/compilers/nextpnr/default.nix |   6 +-
 .../compilers/oraclejdk/jdk-linux-base.nix    |   2 +-
 pkgs/development/compilers/orc/default.nix    |   2 +-
 pkgs/development/compilers/solc/default.nix   |   8 +-
 pkgs/development/compilers/vlang/default.nix  |   2 +-
 .../coq-modules/interval/default.nix          |   2 +-
 pkgs/development/haskell-modules/default.nix  |   2 +-
 .../interpreters/octave/default.nix           |  30 +--
 .../python/cpython/2.7/default.nix            |   2 +-
 .../interpreters/python/cpython/default.nix   |   8 +-
 .../interpreters/python/pypy/default.nix      |   2 +-
 pkgs/development/libraries/aravis/default.nix |  14 +-
 .../libraries/audio/suil/default.nix          |   4 +-
 pkgs/development/libraries/avahi/default.nix  |   8 +-
 pkgs/development/libraries/cairo/default.nix  |   2 +-
 pkgs/development/libraries/celt/generic.nix   |   2 +-
 pkgs/development/libraries/dbus/default.nix   |   6 +-
 pkgs/development/libraries/faac/default.nix   |   2 +-
 .../libraries/ffmpeg-full/default.nix         | 172 +++++++++---------
 pkgs/development/libraries/ffmpeg/generic.nix |  10 +-
 pkgs/development/libraries/fftw/default.nix   |   2 +-
 pkgs/development/libraries/flint/default.nix  |   2 +-
 .../development/libraries/freetds/default.nix |   2 +-
 pkgs/development/libraries/gd/default.nix     |   8 +-
 pkgs/development/libraries/glib/default.nix   |   2 +-
 pkgs/development/libraries/glibc/common.nix   |   4 +-
 pkgs/development/libraries/gloox/default.nix  |   6 +-
 pkgs/development/libraries/gpgme/default.nix  |   4 +-
 pkgs/development/libraries/gss/default.nix    |   2 +-
 .../libraries/highfive/default.nix            |   4 +-
 pkgs/development/libraries/imlib2/default.nix |   2 +-
 pkgs/development/libraries/kmsxx/default.nix  |   2 +-
 pkgs/development/libraries/lame/default.nix   |   8 +-
 .../libraries/libappindicator/default.nix     |   6 +-
 pkgs/development/libraries/libass/default.nix |   2 +-
 .../libraries/libbluray/default.nix           |  10 +-
 .../libraries/libdbi-drivers/default.nix      |   6 +-
 .../libraries/libdbusmenu/default.nix         |   2 +-
 .../libraries/libextractor/default.nix        |   6 +-
 pkgs/development/libraries/libgda/default.nix |   4 +-
 .../libraries/libindicator/default.nix        |   2 +-
 .../libraries/libinfinity/default.nix         |   2 +-
 .../libraries/libinput/default.nix            |   6 +-
 .../libraries/liblogging/default.nix          |   2 +-
 .../libraries/liboping/default.nix            |   2 +-
 .../libraries/libosinfo/default.nix           |   2 +-
 .../development/libraries/libwebp/default.nix |  10 +-
 pkgs/development/libraries/mapnik/default.nix |   2 +-
 pkgs/development/libraries/mygui/default.nix  |   2 +-
 pkgs/development/libraries/neon/0.29.nix      |   4 +-
 pkgs/development/libraries/neon/default.nix   |   4 +-
 .../development/libraries/nghttp2/default.nix |  16 +-
 pkgs/development/libraries/ntl/default.nix    |   2 +-
 .../libraries/openal-soft/default.nix         |   4 +-
 .../libraries/pipewire/default.nix            |  10 +-
 pkgs/development/libraries/png++/default.nix  |   2 +-
 .../development/libraries/poppler/default.nix |   4 +-
 .../libraries/qscintilla/default.nix          |   2 +-
 .../libraries/qt-5/modules/qtbase.nix         |   4 +-
 .../libraries/qt-5/modules/qtwebengine.nix    |   2 +-
 .../libraries/qtkeychain/default.nix          |   4 +-
 .../astronomy/indilib/indi-with-drivers.nix   |   2 +-
 .../libraries/science/math/caffe2/default.nix |  16 +-
 pkgs/development/libraries/sqlite/default.nix |   2 +-
 pkgs/development/libraries/srtp/default.nix   |   2 +-
 .../development/libraries/tachyon/default.nix |   6 +-
 .../development/libraries/ucommon/default.nix |   2 +-
 .../libraries/waylandpp/default.nix           |   2 +-
 .../libraries/wiredtiger/default.nix          |   4 +-
 .../libraries/wxwidgets/2.8/default.nix       |   2 +-
 .../libraries/wxwidgets/2.9/default.nix       |   4 +-
 .../libraries/wxwidgets/3.1/default.nix       |  16 +-
 pkgs/development/misc/msp430/mspdebug.nix     |   8 +-
 .../development/misc/msp430/mspds/default.nix |   2 +-
 .../development/mobile/androidenv/default.nix |   4 +-
 .../ocaml-modules/nocrypto/default.nix        |   2 +-
 .../ocaml-modules/notty/default.nix           |   2 +-
 .../python-modules/arelle/default.nix         |   2 +-
 .../python-modules/boto3/default.nix          |   2 +-
 .../python-modules/cmd2/default.nix           |   4 +-
 .../python-modules/cvxopt/default.nix         |   6 +-
 .../python-modules/datadog/default.nix        |   2 +-
 .../python-modules/flake8/default.nix         |   2 +-
 .../python-modules/h5py/default.nix           |   2 +-
 .../python-modules/hoomd-blue/default.nix     |   2 +-
 .../python-modules/hyperlink/default.nix      |   2 +-
 .../python-modules/lightgbm/default.nix       |   2 +-
 .../python-modules/panel/default.nix          |   6 +-
 .../python-modules/pathlib2/default.nix       |   4 +-
 .../python-modules/pecan/default.nix          |   2 +-
 .../python-modules/protobuf/default.nix       |   2 +-
 .../python-modules/purepng/default.nix        |   4 +-
 .../python-language-server/default.nix        |  18 +-
 .../python-modules/ruamel_yaml/0.16.nix       |   4 +-
 .../python-modules/ruamel_yaml/default.nix    |   4 +-
 .../python-modules/s3transfer/default.nix     |   2 +-
 .../python-modules/sqlalchemy/default.nix     |   2 +-
 pkgs/development/python-modules/tornado/5.nix |  10 +-
 .../tools/haskell/lambdabot/default.nix       |   2 +-
 .../tools/misc/binutils/default.nix           |   2 +-
 pkgs/development/tools/misc/gdb/default.nix   |   4 +-
 .../tools/misc/srecord/default.nix            |   2 +-
 pkgs/development/tools/misc/ycmd/default.nix  |  12 +-
 pkgs/development/tools/rund/default.nix       |   2 +-
 .../yarn2nix-moretea/yarn2nix/default.nix     |   6 +-
 pkgs/games/arx-libertatis/default.nix         |   8 +-
 pkgs/games/crawl/default.nix                  |   2 +-
 pkgs/games/easyrpg-player/default.nix         |   6 +-
 pkgs/games/minecraft/default.nix              |   4 +-
 pkgs/games/prboom/default.nix                 |   4 +-
 pkgs/games/residualvm/default.nix             |   2 +-
 pkgs/games/spring/default.nix                 |   2 +-
 pkgs/games/tintin/default.nix                 |   2 +-
 pkgs/games/tinyfugue/default.nix              |   2 +-
 pkgs/misc/cups/default.nix                    |   8 +-
 pkgs/misc/emulators/dolphin-emu/default.nix   |   2 +-
 pkgs/misc/emulators/dolphin-emu/master.nix    |   2 +-
 pkgs/misc/emulators/mednaffe/default.nix      |   4 +-
 pkgs/misc/emulators/retroarch/default.nix     |  26 +--
 pkgs/misc/emulators/wine/sources.nix          |   2 +-
 pkgs/misc/emulators/yabause/default.nix       |   2 +-
 pkgs/misc/ghostscript/default.nix             |   4 +-
 pkgs/misc/gnash/default.nix                   |  18 +-
 pkgs/misc/jackaudio/default.nix               |   4 +-
 pkgs/misc/jackaudio/jack1.nix                 |   2 +-
 pkgs/misc/screensavers/xlockmore/default.nix  |   2 +-
 pkgs/misc/tpm2-pkcs11/default.nix             |   2 +-
 pkgs/os-specific/darwin/cctools/port.nix      |   2 +-
 .../alsa-project/alsa-plugins/default.nix     |   2 +-
 pkgs/os-specific/linux/amdgpu-pro/default.nix |   2 +-
 pkgs/os-specific/linux/conky/default.nix      |  32 ++--
 pkgs/os-specific/linux/cryptodev/default.nix  |   2 +-
 pkgs/os-specific/linux/guvcview/default.nix   |  10 +-
 pkgs/os-specific/linux/hostapd/default.nix    |   2 +-
 pkgs/os-specific/linux/jfbview/default.nix    |   2 +-
 pkgs/os-specific/linux/kernel/generic.nix     |  10 +-
 pkgs/os-specific/linux/libcap/default.nix     |   2 +-
 pkgs/os-specific/linux/libselinux/default.nix |   2 +-
 .../os-specific/linux/libsemanage/default.nix |   2 +-
 pkgs/os-specific/linux/lvm2/default.nix       |   2 +-
 pkgs/os-specific/linux/lxc/default.nix        |   4 +-
 pkgs/os-specific/linux/musl/default.nix       |   2 +-
 pkgs/os-specific/linux/prl-tools/default.nix  |   2 +-
 pkgs/os-specific/linux/shadow/default.nix     |   2 +-
 pkgs/os-specific/linux/systemd/default.nix    |   2 +-
 pkgs/os-specific/linux/util-linux/default.nix |   2 +-
 pkgs/servers/atlassian/confluence.nix         |   2 +-
 pkgs/servers/gpsd/default.nix                 |   4 +-
 pkgs/servers/http/hiawatha/default.nix        |   2 +-
 pkgs/servers/http/unit/default.nix            |   2 +-
 pkgs/servers/hylafaxplus/default.nix          |   8 +-
 pkgs/servers/keycloak/default.nix             |   2 +-
 pkgs/servers/mail/nullmailer/default.nix      |   2 +-
 .../monitoring/plugins/wmiplus/default.nix    |   2 +-
 pkgs/servers/shishi/default.nix               |   2 +-
 pkgs/shells/bash/4.4.nix                      |   4 +-
 pkgs/shells/bash/5.1.nix                      |   6 +-
 pkgs/shells/rc/default.nix                    |   2 +-
 pkgs/tools/X11/setroot/default.nix            |   2 +-
 pkgs/tools/X11/xdg-utils/default.nix          |   2 +-
 pkgs/tools/X11/xloadimage/default.nix         |   6 +-
 pkgs/tools/archivers/wimlib/default.nix       |  10 +-
 pkgs/tools/backup/bareos/default.nix          |   6 +-
 pkgs/tools/backup/bup/default.nix             |   2 +-
 pkgs/tools/backup/tsm-client/default.nix      |   6 +-
 pkgs/tools/compression/xdelta/default.nix     |   2 +-
 pkgs/tools/compression/xdelta/unstable.nix    |   2 +-
 pkgs/tools/filesystems/duperemove/default.nix |   2 +-
 pkgs/tools/filesystems/f3/default.nix         |   2 +-
 pkgs/tools/graphics/gmic-qt/default.nix       |   4 +-
 pkgs/tools/graphics/gnuplot/default.nix       |  16 +-
 pkgs/tools/inputmethods/ibus/default.nix      |   8 +-
 .../libinput-gestures/default.nix             |   2 +-
 pkgs/tools/inputmethods/uim/default.nix       |  20 +-
 pkgs/tools/misc/coreutils/default.nix         |  10 +-
 pkgs/tools/misc/duc/default.nix               |   2 +-
 pkgs/tools/misc/ffsend/default.nix            |   2 +-
 pkgs/tools/misc/hdf5/1.10.nix                 |   2 +-
 pkgs/tools/misc/hdf5/default.nix              |   6 +-
 pkgs/tools/misc/heimdall/default.nix          |   2 +-
 pkgs/tools/misc/ipxe/default.nix              |   2 +-
 pkgs/tools/misc/pb_cli/default.nix            |   2 +-
 pkgs/tools/misc/screen/default.nix            |   2 +-
 pkgs/tools/misc/xxv/default.nix               |   4 +-
 pkgs/tools/networking/connman/connman.nix     |  16 +-
 pkgs/tools/networking/curl/default.nix        |  20 +-
 pkgs/tools/networking/dhcp/default.nix        |   2 +-
 pkgs/tools/networking/haproxy/default.nix     |   2 +-
 pkgs/tools/networking/httping/default.nix     |   2 +-
 pkgs/tools/networking/i2pd/default.nix        |   2 +-
 pkgs/tools/networking/ipv6calc/default.nix    |   2 +-
 pkgs/tools/networking/ntp/default.nix         |   2 +-
 pkgs/tools/networking/openconnect/default.nix |   4 +-
 .../tools/networking/openfortivpn/default.nix |   2 +-
 pkgs/tools/networking/pmacct/default.nix      |  12 +-
 pkgs/tools/networking/sipsak/default.nix      |   2 +-
 pkgs/tools/networking/ssmtp/default.nix       |   2 +-
 pkgs/tools/networking/toxvpn/default.nix      |   2 +-
 pkgs/tools/networking/uget/default.nix        |   2 +-
 pkgs/tools/networking/unbound/default.nix     |   2 +-
 pkgs/tools/networking/wget/default.nix        |   4 +-
 .../disnix/dysnomia/default.nix               |  10 +-
 pkgs/tools/package-management/nix/default.nix |   2 +-
 pkgs/tools/security/gnupg/22.nix              |   5 +-
 pkgs/tools/security/krunner-pass/default.nix  |   4 +-
 pkgs/tools/security/nmap/default.nix          |   8 +-
 pkgs/tools/security/pass/default.nix          |   6 +-
 pkgs/tools/security/pinentry/default.nix      |   2 +-
 pkgs/tools/security/rng-tools/default.nix     |   8 +-
 pkgs/tools/security/tpm2-tools/default.nix    |   2 +-
 pkgs/tools/system/hardinfo/default.nix        |   2 +-
 pkgs/tools/system/logrotate/default.nix       |   2 +-
 pkgs/tools/system/plan9port/default.nix       |  14 +-
 pkgs/tools/system/rsyslog/default.nix         |  14 +-
 pkgs/tools/system/testdisk/default.nix        |   6 +-
 pkgs/tools/text/diffutils/default.nix         |   2 +-
 pkgs/tools/text/gawk/default.nix              |   2 +-
 pkgs/tools/typesetting/asciidoc/default.nix   |  50 ++---
 .../tools/typesetting/tex/dblatex/default.nix |   2 +-
 pkgs/tools/video/rtmpdump/default.nix         |   4 +-
 pkgs/tools/virtualization/ovftool/default.nix |   2 +-
 pkgs/top-level/all-packages.nix               |   4 +-
 330 files changed, 1075 insertions(+), 1072 deletions(-)

diff --git a/pkgs/applications/audio/audio-recorder/default.nix b/pkgs/applications/audio/audio-recorder/default.nix
index 6a4abbbdf534..bb89cb45672b 100644
--- a/pkgs/applications/audio/audio-recorder/default.nix
+++ b/pkgs/applications/audio/audio-recorder/default.nix
@@ -2,7 +2,7 @@
 , pkg-config, intltool
 , glib, dbus, gtk3, libappindicator-gtk3, gst_all_1
 , librsvg, wrapGAppsHook
-, pulseaudioSupport ? true, libpulseaudio ? null }:
+, pulseaudioSupport ? true, libpulseaudio }:
 
 stdenv.mkDerivation rec {
   pname = "audio-recorder";
diff --git a/pkgs/applications/audio/axoloti/libusb1.nix b/pkgs/applications/audio/axoloti/libusb1.nix
index b6c2a1b1ae6e..fdc1a9a10c42 100644
--- a/pkgs/applications/audio/axoloti/libusb1.nix
+++ b/pkgs/applications/audio/axoloti/libusb1.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, pkg-config, systemd ? null, libobjc, IOKit, fetchpatch }:
+{ stdenv, lib, fetchurl, pkg-config, systemd, libobjc, IOKit, fetchpatch }:
 
 stdenv.mkDerivation rec {
   name = "libusb-1.0.19";
diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index bdafb93955c6..fafd529a469e 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -1,9 +1,9 @@
 { lib, stdenv, fetchFromGitHub, alsa-lib, file, fluidsynth, jack2,
   liblo, libpulseaudio, libsndfile, pkg-config, python3Packages,
   which, withFrontend ? true,
-  withQt ? true, qtbase ? null, wrapQtAppsHook ? null,
-  withGtk2 ? true, gtk2 ? null,
-  withGtk3 ? true, gtk3 ? null }:
+  withQt ? true, qtbase, wrapQtAppsHook,
+  withGtk2 ? true, gtk2,
+  withGtk3 ? true, gtk3 }:
 
 with lib;
 
diff --git a/pkgs/applications/audio/cmus/default.nix b/pkgs/applications/audio/cmus/default.nix
index ea7ad1015be9..89079bce0028 100644
--- a/pkgs/applications/audio/cmus/default.nix
+++ b/pkgs/applications/audio/cmus/default.nix
@@ -1,14 +1,14 @@
 { config, lib, stdenv, fetchFromGitHub, runCommand, ncurses, pkg-config
 , libiconv, CoreAudio, AudioUnit
 
-, alsaSupport ? stdenv.isLinux, alsa-lib ? null
+, alsaSupport ? stdenv.isLinux, alsa-lib
 # simple fallback for everyone else
-, aoSupport ? !stdenv.isLinux, libao ? null
-, jackSupport ? false, libjack ? null
-, samplerateSupport ? jackSupport, libsamplerate ? null
-, ossSupport ? false, alsa-oss ? null
-, pulseaudioSupport ? config.pulseaudio or false, libpulseaudio ? null
-, mprisSupport ? stdenv.isLinux, systemd ? null
+, aoSupport ? !stdenv.isLinux, libao
+, jackSupport ? false, libjack
+, samplerateSupport ? jackSupport, libsamplerate
+, ossSupport ? false, alsa-oss
+, pulseaudioSupport ? config.pulseaudio or false, libpulseaudio
+, mprisSupport ? stdenv.isLinux, systemd
 
 # TODO: add these
 #, artsSupport
@@ -17,23 +17,23 @@
 #, sunSupport
 #, waveoutSupport
 
-, cddbSupport ? true, libcddb ? null
-, cdioSupport ? true, libcdio ? null, libcdio-paranoia ? null
-, cueSupport ? true, libcue ? null
-, discidSupport ? (!stdenv.isDarwin), libdiscid ? null
-, ffmpegSupport ? true, ffmpeg ? null
-, flacSupport ? true, flac ? null
-, madSupport ? true, libmad ? null
-, mikmodSupport ? true, libmikmod ? null
-, modplugSupport ? true, libmodplug ? null
-, mpcSupport ? true, libmpcdec ? null
-, tremorSupport ? false, tremor ? null
-, vorbisSupport ? true, libvorbis ? null
-, wavpackSupport ? true, wavpack ? null
-, opusSupport ? true, opusfile ? null
-
-, aacSupport ? false, faad2 ? null # already handled by ffmpeg
-, mp4Support ? false, mp4v2 ? null # ffmpeg does support mp4 better
+, cddbSupport ? true, libcddb
+, cdioSupport ? true, libcdio, libcdio-paranoia
+, cueSupport ? true, libcue
+, discidSupport ? (!stdenv.isDarwin), libdiscid
+, ffmpegSupport ? true, ffmpeg
+, flacSupport ? true, flac
+, madSupport ? true, libmad
+, mikmodSupport ? true, libmikmod
+, modplugSupport ? true, libmodplug
+, mpcSupport ? true, libmpcdec
+, tremorSupport ? false, tremor
+, vorbisSupport ? true, libvorbis
+, wavpackSupport ? true, wavpack
+, opusSupport ? true, opusfile
+
+, aacSupport ? false, faad2 # already handled by ffmpeg
+, mp4Support ? false, mp4v2 # ffmpeg does support mp4 better
 
 # not in nixpkgs
 #, vtxSupport ? true, libayemu ? null
diff --git a/pkgs/applications/audio/csound/default.nix b/pkgs/applications/audio/csound/default.nix
index 029710206f03..d717862bbc00 100644
--- a/pkgs/applications/audio/csound/default.nix
+++ b/pkgs/applications/audio/csound/default.nix
@@ -1,15 +1,15 @@
 { lib, stdenv, fetchFromGitHub, cmake, libsndfile, libsamplerate, flex, bison, boost, gettext
-, alsa-lib ? null
-, libpulseaudio ? null
-, libjack2 ? null
-, liblo ? null
-, ladspa-sdk ? null
-, fluidsynth ? null
-# , gmm ? null  # opcodes don't build with gmm 5.1
-, eigen ? null
-, curl ? null
+, alsa-lib
+, libpulseaudio
+, libjack2
+, liblo
+, ladspa-sdk
+, fluidsynth
+# , gmm  # opcodes don't build with gmm 5.1
+, eigen
+, curl
 , tcltk ? null
-, fltk ? null
+, fltk
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
index c1cecc13ec56..66e80ef2bb50 100644
--- a/pkgs/applications/audio/deadbeef/default.nix
+++ b/pkgs/applications/audio/deadbeef/default.nix
@@ -6,32 +6,32 @@
 , pkg-config
 , jansson
 # deadbeef can use either gtk2 or gtk3
-, gtk2Support ? false, gtk2 ? null
-, gtk3Support ? true, gtk3 ? null, gsettings-desktop-schemas ? null, wrapGAppsHook ? null
+, gtk2Support ? false, gtk2
+, gtk3Support ? true, gtk3, gsettings-desktop-schemas, wrapGAppsHook
 # input plugins
-, vorbisSupport ? true, libvorbis ? null
-, mp123Support ? true, libmad ? null
-, flacSupport ? true, flac ? null
-, wavSupport ? true, libsndfile ? null
-, cdaSupport ? true, libcdio ? null, libcddb ? null
-, aacSupport ? true, faad2 ? null
-, opusSupport ? true, opusfile ? null
-, wavpackSupport ? false, wavpack ? null
-, ffmpegSupport ? false, ffmpeg ? null
-, apeSupport ? true, yasm ? null
+, vorbisSupport ? true, libvorbis
+, mp123Support ? true, libmad
+, flacSupport ? true, flac
+, wavSupport ? true, libsndfile
+, cdaSupport ? true, libcdio, libcddb
+, aacSupport ? true, faad2
+, opusSupport ? true, opusfile
+, wavpackSupport ? false, wavpack
+, ffmpegSupport ? false, ffmpeg
+, apeSupport ? true, yasm
 # misc plugins
-, zipSupport ? true, libzip ? null
-, artworkSupport ? true, imlib2 ? null
-, hotkeysSupport ? true, libX11 ? null
-, osdSupport ? true, dbus ? null
+, zipSupport ? true, libzip
+, artworkSupport ? true, imlib2
+, hotkeysSupport ? true, libX11
+, osdSupport ? true, dbus
 # output plugins
-, alsaSupport ? true, alsa-lib ? null
-, pulseSupport ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
+, alsaSupport ? true, alsa-lib
+, pulseSupport ? config.pulseaudio or stdenv.isLinux, libpulseaudio
 # effect plugins
-, resamplerSupport ? true, libsamplerate ? null
-, overloadSupport ? true, zlib ? null
+, resamplerSupport ? true, libsamplerate
+, overloadSupport ? true, zlib
 # transports
-, remoteSupport ? true, curl ? null
+, remoteSupport ? true, curl
 }:
 
 assert gtk2Support || gtk3Support;
diff --git a/pkgs/applications/audio/fmit/default.nix b/pkgs/applications/audio/fmit/default.nix
index 967c984bc50d..0a3cee163fd9 100644
--- a/pkgs/applications/audio/fmit/default.nix
+++ b/pkgs/applications/audio/fmit/default.nix
@@ -1,7 +1,7 @@
 { lib, mkDerivation, fetchFromGitHub, fftw, qtbase, qtmultimedia, qmake, itstool, wrapQtAppsHook
-, alsaSupport ? true, alsa-lib ? null
-, jackSupport ? false, libjack2 ? null
-, portaudioSupport ? false, portaudio ? null }:
+, alsaSupport ? true, alsa-lib
+, jackSupport ? false, libjack2
+, portaudioSupport ? false, portaudio }:
 
 assert alsaSupport -> alsa-lib != null;
 assert jackSupport -> libjack2 != null;
diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
index 61f709b33e15..11e4992ec328 100644
--- a/pkgs/applications/audio/librespot/default.nix
+++ b/pkgs/applications/audio/librespot/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitHub, rustPlatform, pkg-config, openssl, withRodio ? true
-, withALSA ? true, alsa-lib ? null, withPulseAudio ? false, libpulseaudio ? null
-, withPortAudio ? false, portaudio ? null }:
+, withALSA ? true, alsa-lib, withPulseAudio ? false, libpulseaudio
+, withPortAudio ? false, portaudio }:
 
 rustPlatform.buildRustPackage rec {
   pname = "librespot";
diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
index f791ad51bf9c..f647eab273de 100644
--- a/pkgs/applications/audio/lmms/default.nix
+++ b/pkgs/applications/audio/lmms/default.nix
@@ -1,7 +1,7 @@
-{ lib, fetchFromGitHub, cmake, pkg-config, alsa-lib ? null, fftwFloat, fltk13
-, fluidsynth_1 ? null, lame ? null, libgig ? null, libjack2 ? null, libpulseaudio ? null
-, libsamplerate, libsoundio ? null, libsndfile, libvorbis ? null, portaudio ? null
-, qtbase, qtx11extras, qttools, SDL ? null, mkDerivation }:
+{ lib, fetchFromGitHub, cmake, pkg-config, alsa-lib, fftwFloat, fltk13
+, fluidsynth_1, lame, libgig, libjack2, libpulseaudio
+, libsamplerate, libsoundio, libsndfile, libvorbis, portaudio
+, qtbase, qtx11extras, qttools, SDL, mkDerivation }:
 
 mkDerivation rec {
   pname = "lmms";
diff --git a/pkgs/applications/audio/ncmpcpp/default.nix b/pkgs/applications/audio/ncmpcpp/default.nix
index fee5dc88403f..44df2f094453 100644
--- a/pkgs/applications/audio/ncmpcpp/default.nix
+++ b/pkgs/applications/audio/ncmpcpp/default.nix
@@ -10,9 +10,9 @@
 , icu
 , curl
 , outputsSupport ? true # outputs screen
-, visualizerSupport ? false, fftw ? null # visualizer screen
+, visualizerSupport ? false, fftw # visualizer screen
 , clockSupport ? true # clock screen
-, taglibSupport ? true, taglib ? null # tag editor
+, taglibSupport ? true, taglib # tag editor
 }:
 
 assert visualizerSupport -> (fftw != null);
diff --git a/pkgs/applications/audio/ncspot/default.nix b/pkgs/applications/audio/ncspot/default.nix
index 0a887ebaf3db..64f775ba9139 100644
--- a/pkgs/applications/audio/ncspot/default.nix
+++ b/pkgs/applications/audio/ncspot/default.nix
@@ -1,8 +1,8 @@
 { stdenv, lib, fetchFromGitHub, rustPlatform, pkg-config, ncurses, openssl, libiconv
-, withALSA ? true, alsa-lib ? null
-, withPulseAudio ? false, libpulseaudio ? null
-, withPortAudio ? false, portaudio ? null
-, withMPRIS ? false, dbus ? null
+, withALSA ? true, alsa-lib
+, withPulseAudio ? false, libpulseaudio
+, withPortAudio ? false, portaudio
+, withMPRIS ? false, dbus
 }:
 
 let
diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
index 83de192c6b31..a7120949140b 100644
--- a/pkgs/applications/audio/pulseaudio-dlna/default.nix
+++ b/pkgs/applications/audio/pulseaudio-dlna/default.nix
@@ -1,10 +1,10 @@
 { fetchFromGitHub, lib, pythonPackages
-, mp3Support ? true, lame ? null
-, opusSupport ? true, opusTools ? null
-, faacSupport ? false, faac ? null
-, flacSupport ? true, flac ? null
-, soxSupport ? true, sox ? null
-, vorbisSupport ? true, vorbis-tools ? null
+, mp3Support ? true, lame
+, opusSupport ? true, opusTools
+, faacSupport ? false, faac
+, flacSupport ? true, flac
+, soxSupport ? true, sox
+, vorbisSupport ? true, vorbis-tools
 }:
 
 assert mp3Support -> lame != null;
diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 6c8ad8225f0b..b392d3f1be7d 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -3,8 +3,8 @@
   gst_all_1, withGstPlugins ? true,
   xineBackend ? false, xine-lib,
   withDbusPython ? false, withPyInotify ? false, withMusicBrainzNgs ? false, withPahoMqtt ? false,
-  webkitgtk ? null,
-  keybinder3 ? null, gtksourceview ? null, libmodplug ? null, kakasi ? null, libappindicator-gtk3 ? null }:
+  webkitgtk,
+  keybinder3, gtksourceview, libmodplug, kakasi, libappindicator-gtk3 }:
 
 let optionals = lib.optionals; in
 python3.pkgs.buildPythonApplication rec {
diff --git a/pkgs/applications/audio/rosegarden/default.nix b/pkgs/applications/audio/rosegarden/default.nix
index 38d8a8769628..5c53346c2f2f 100644
--- a/pkgs/applications/audio/rosegarden/default.nix
+++ b/pkgs/applications/audio/rosegarden/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, cmake, makedepend, perl, pkg-config, qttools, wrapQtAppsHook
 , dssi, fftwSinglePrec, ladspaH, ladspaPlugins, libjack2, alsa-lib
-, liblo, libsamplerate, libsndfile, lirc ? null, lrdf, qtbase }:
+, liblo, libsamplerate, libsndfile, lirc, lrdf, qtbase }:
 
 stdenv.mkDerivation (rec {
   version = "20.12";
diff --git a/pkgs/applications/blockchains/bitcoin-abc.nix b/pkgs/applications/blockchains/bitcoin-abc.nix
index 446aafab8cee..533974f0cad8 100644
--- a/pkgs/applications/blockchains/bitcoin-abc.nix
+++ b/pkgs/applications/blockchains/bitcoin-abc.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, mkDerivation, fetchFromGitHub, pkg-config, cmake, openssl, db53, boost
-, zlib, miniupnpc, qtbase ? null , qttools ? null, util-linux, protobuf, qrencode, libevent
+, zlib, miniupnpc, qtbase, qttools, util-linux, protobuf, qrencode, libevent
 , withGui, python3, jemalloc, zeromq4 }:
 
 with lib;
diff --git a/pkgs/applications/blockchains/bitcoin-classic.nix b/pkgs/applications/blockchains/bitcoin-classic.nix
index f578313323c0..93bd4bf59673 100644
--- a/pkgs/applications/blockchains/bitcoin-classic.nix
+++ b/pkgs/applications/blockchains/bitcoin-classic.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, openssl, db48, boost
-, zlib, miniupnpc, qtbase ? null, qttools ? null, util-linux, protobuf, qrencode, libevent
+, zlib, miniupnpc, qtbase, qttools, util-linux, protobuf, qrencode, libevent
 , withGui }:
 
 with lib;
diff --git a/pkgs/applications/blockchains/bitcoin-gold.nix b/pkgs/applications/blockchains/bitcoin-gold.nix
index 5d6775f729aa..7f0567aaa6ba 100644
--- a/pkgs/applications/blockchains/bitcoin-gold.nix
+++ b/pkgs/applications/blockchains/bitcoin-gold.nix
@@ -12,9 +12,9 @@
 , zeromq
 , libsodium
 , withGui
-, qtbase ? null
-, qttools ? null
-, wrapQtAppsHook ? null
+, qtbase
+, qttools
+, wrapQtAppsHook
 }:
 
 with lib;
diff --git a/pkgs/applications/blockchains/bitcoin-unlimited.nix b/pkgs/applications/blockchains/bitcoin-unlimited.nix
index f1825b0cbda8..9201ec6519f1 100644
--- a/pkgs/applications/blockchains/bitcoin-unlimited.nix
+++ b/pkgs/applications/blockchains/bitcoin-unlimited.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, openssl, db48, boost
 , zlib, miniupnpc, util-linux, protobuf, qrencode, libevent, python3
-, withGui, wrapQtAppsHook ? null, qtbase ? null, qttools ? null
+, withGui, wrapQtAppsHook, qtbase, qttools
 , Foundation, ApplicationServices, AppKit }:
 
 with lib;
diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
index 00727d294df2..53673ad9292f 100644
--- a/pkgs/applications/blockchains/bitcoin.nix
+++ b/pkgs/applications/blockchains/bitcoin.nix
@@ -5,7 +5,7 @@
 , pkg-config
 , util-linux
 , hexdump
-, wrapQtAppsHook ? null
+, wrapQtAppsHook
 , boost
 , libevent
 , miniupnpc
@@ -14,8 +14,8 @@
 , db48
 , sqlite
 , qrencode
-, qtbase ? null
-, qttools ? null
+, qtbase
+, qttools
 , python3
 , nixosTests
 , withGui
diff --git a/pkgs/applications/blockchains/digibyte.nix b/pkgs/applications/blockchains/digibyte.nix
index acf0b355e640..488d99e089cb 100644
--- a/pkgs/applications/blockchains/digibyte.nix
+++ b/pkgs/applications/blockchains/digibyte.nix
@@ -10,9 +10,9 @@
 , hexdump
 , zeromq
 , withGui
-, qtbase ? null
-, qttools ? null
-, wrapQtAppsHook ? null
+, qtbase
+, qttools
+, wrapQtAppsHook
 }:
 
 with lib;
diff --git a/pkgs/applications/blockchains/elements.nix b/pkgs/applications/blockchains/elements.nix
index c44f2078dae3..4d3c8ff06a76 100644
--- a/pkgs/applications/blockchains/elements.nix
+++ b/pkgs/applications/blockchains/elements.nix
@@ -5,7 +5,7 @@
 , pkg-config
 , util-linux
 , hexdump
-, wrapQtAppsHook ? null
+, wrapQtAppsHook
 , boost
 , libevent
 , miniupnpc
@@ -14,8 +14,8 @@
 , db48
 , sqlite
 , qrencode
-, qtbase ? null
-, qttools ? null
+, qtbase
+, qttools
 , python3
 , openssl
 , withGui
diff --git a/pkgs/applications/blockchains/pivx.nix b/pkgs/applications/blockchains/pivx.nix
index 58986a106763..d900868e66fc 100644
--- a/pkgs/applications/blockchains/pivx.nix
+++ b/pkgs/applications/blockchains/pivx.nix
@@ -1,7 +1,7 @@
-{ fetchFromGitHub, lib, stdenv, pkg-config, autoreconfHook, wrapQtAppsHook ? null
+{ fetchFromGitHub, lib, stdenv, pkg-config, autoreconfHook, wrapQtAppsHook
 , openssl, db48, boost, zlib, miniupnpc, gmp
 , qrencode, glib, protobuf, yasm, libevent
-, util-linux, qtbase ? null, qttools ? null
+, util-linux, qtbase, qttools
 , enableUpnp ? false
 , disableWallet ? false
 , disableDaemon ? false
diff --git a/pkgs/applications/blockchains/vertcoin.nix b/pkgs/applications/blockchains/vertcoin.nix
index acb02298e116..8bd911789b42 100644
--- a/pkgs/applications/blockchains/vertcoin.nix
+++ b/pkgs/applications/blockchains/vertcoin.nix
@@ -10,9 +10,9 @@
 , hexdump
 , zeromq
 , withGui
-, qtbase ? null
-, qttools ? null
-, wrapQtAppsHook ? null
+, qtbase
+, qttools
+, wrapQtAppsHook
 }:
 
 with lib;
diff --git a/pkgs/applications/editors/code-browser/default.nix b/pkgs/applications/editors/code-browser/default.nix
index ea4398cc4a5c..b9aecc074978 100644
--- a/pkgs/applications/editors/code-browser/default.nix
+++ b/pkgs/applications/editors/code-browser/default.nix
@@ -7,7 +7,7 @@
 , gtk3
 , pkg-config
 , withQt ? false
-, withGtk ? false, wrapQtAppsHook ? null
+, withGtk ? false, wrapQtAppsHook
 }:
 stdenv.mkDerivation rec {
   pname = "code-browser";
diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 000726dd81aa..673734810f7d 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, makeDesktopItem, makeWrapper
 , freetype, fontconfig, libX11, libXrender, zlib
 , glib, gtk3, gtk2, libXtst, jdk, jdk8, gsettings-desktop-schemas
-, webkitgtk ? null  # for internal web browser
+, webkitgtk  # for internal web browser
 , buildEnv, runCommand
 , callPackage
 }:
diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index bcd55258a49d..bfcc7401e080 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -13,15 +13,15 @@
 , sigtool, jansson, harfbuzz
 , dontRecurseIntoAttrs ,emacsPackagesFor
 , libgccjit, targetPlatform, makeWrapper # native-comp params
-, systemd ? null
+, systemd
 , withX ? !stdenv.isDarwin
 , withNS ? stdenv.isDarwin
-, withGTK2 ? false, gtk2-x11 ? null
-, withGTK3 ? true, gtk3-x11 ? null, gsettings-desktop-schemas ? null
-, withXwidgets ? false, webkitgtk ? null, wrapGAppsHook ? null, glib-networking ? null
-, withMotif ? false, motif ? null
+, withGTK2 ? false, gtk2-x11
+, withGTK3 ? true, gtk3-x11, gsettings-desktop-schemas
+, withXwidgets ? false, webkitgtk, wrapGAppsHook, glib-networking
+, withMotif ? false, motif
 , withCsrc ? true
-, srcRepo ? false, autoreconfHook ? null, texinfo ? null
+, srcRepo ? false, autoreconfHook, texinfo
 , siteStart ? ./site-start.el
 , nativeComp ? false
 , withImageMagick ? lib.versionOlder version "27" && (withX || withNS)
diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
index bd61933b38d7..2e6a7c10a7c1 100644
--- a/pkgs/applications/editors/nano/default.nix
+++ b/pkgs/applications/editors/nano/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, fetchFromGitHub, ncurses, texinfo, writeScript
 , common-updater-scripts, git, nix, nixfmt, coreutils, gnused, nixosTests
-, gettext ? null, enableNls ? true, enableTiny ? false }:
+, gettext, enableNls ? true, enableTiny ? false }:
 
 assert enableNls -> (gettext != null);
 
diff --git a/pkgs/applications/editors/texmacs/darwin.nix b/pkgs/applications/editors/texmacs/darwin.nix
index ff090dd3259a..5a04e445ff2d 100644
--- a/pkgs/applications/editors/texmacs/darwin.nix
+++ b/pkgs/applications/editors/texmacs/darwin.nix
@@ -1,9 +1,9 @@
 { lib, stdenv, callPackage, fetchurl,
   guile_1_8, qt4, zlib, freetype, CoreFoundation, Cocoa, gettext, libiconv, ghostscript,
-  tex ? null,
-  aspell ? null,
-  netpbm ? null,
-  imagemagick ? null,
+  tex,
+  aspell,
+  netpbm,
+  imagemagick,
   extraFonts ? false,
   chineseFonts ? false,
   japaneseFonts ? false,
diff --git a/pkgs/applications/editors/texmacs/default.nix b/pkgs/applications/editors/texmacs/default.nix
index 427d0aa3ace8..8e3fe70bcdcf 100644
--- a/pkgs/applications/editors/texmacs/default.nix
+++ b/pkgs/applications/editors/texmacs/default.nix
@@ -2,13 +2,13 @@
   guile_1_8, qtbase, xmodmap, which, freetype,
   libjpeg,
   sqlite,
-  tex ? null,
-  aspell ? null,
-  git ? null,
-  python3 ? null,
+  tex,
+  aspell,
+  git,
+  python3,
   cmake,
   pkg-config,
-  ghostscriptX ? null,
+  ghostscriptX,
   extraFonts ? false,
   chineseFonts ? false,
   japaneseFonts ? false,
diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index c71f057fe0f8..6eda42eb2de8 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -3,7 +3,7 @@
 , darwin
 
 , usePython27 ? false
-, python27 ? null, python37 ? null
+, python27, python37
 }:
 
 let
diff --git a/pkgs/applications/editors/vis/default.nix b/pkgs/applications/editors/vis/default.nix
index 9a020233f3b0..a8451d6e4977 100644
--- a/pkgs/applications/editors/vis/default.nix
+++ b/pkgs/applications/editors/vis/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, makeWrapper, makeDesktopItem
 , ncurses, libtermkey, lpeg, lua
-, acl ? null, libselinux ? null
+, acl, libselinux
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
index cf37512ad9f5..dc93466e6719 100644
--- a/pkgs/applications/graphics/drawpile/default.nix
+++ b/pkgs/applications/graphics/drawpile/default.nix
@@ -27,7 +27,7 @@
 , libmicrohttpd
 , libsodium
 , withSystemd ? stdenv.isLinux
-, systemd ? null
+, systemd
 
 # options
 , buildClient ? true
diff --git a/pkgs/applications/graphics/image_optim/default.nix b/pkgs/applications/graphics/image_optim/default.nix
index ba437eab4122..0e323e1e01f0 100644
--- a/pkgs/applications/graphics/image_optim/default.nix
+++ b/pkgs/applications/graphics/image_optim/default.nix
@@ -1,15 +1,15 @@
 { lib, bundlerApp, bundlerUpdateScript, makeWrapper,
-  withPngcrush ? true,       pngcrush ? null,
-  withPngout ? true,         pngout ? null,
-  withAdvpng ? true,         advancecomp ? null,
-  withOptipng ? true,        optipng ? null,
-  withPngquant ? true,       pngquant ? null,
-  withJhead ? true,          jhead ? null,
-  withJpegoptim ? true,      jpegoptim ? null,
-  withJpegrecompress ? true, jpeg-archive ? null,
-  withJpegtran ? true,       libjpeg ? null,
-  withGifsicle ? true,       gifsicle ? null,
-  withSvgo ? true,           svgo ? null
+  withPngcrush ? true,       pngcrush,
+  withPngout ? true,         pngout,
+  withAdvpng ? true,         advancecomp,
+  withOptipng ? true,        optipng,
+  withPngquant ? true,       pngquant,
+  withJhead ? true,          jhead,
+  withJpegoptim ? true,      jpegoptim,
+  withJpegrecompress ? true, jpeg-archive,
+  withJpegtran ? true,       libjpeg,
+  withGifsicle ? true,       gifsicle,
+  withSvgo ? true,           svgo
 }:
 
 assert withPngcrush       -> pngcrush != null;
diff --git a/pkgs/applications/graphics/mandelbulber/default.nix b/pkgs/applications/graphics/mandelbulber/default.nix
index 9ac853c896e8..df3edb91884d 100644
--- a/pkgs/applications/graphics/mandelbulber/default.nix
+++ b/pkgs/applications/graphics/mandelbulber/default.nix
@@ -10,8 +10,8 @@
 , qtbase
 , qtmultimedia
 , withOpenCL ? true
-, opencl-clhpp ? null
-, ocl-icd ? null
+, opencl-clhpp
+, ocl-icd
 }:
 
 assert withOpenCL -> opencl-clhpp != null;
diff --git a/pkgs/applications/graphics/rx/default.nix b/pkgs/applications/graphics/rx/default.nix
index 55349e8a08d1..650324d32b6f 100644
--- a/pkgs/applications/graphics/rx/default.nix
+++ b/pkgs/applications/graphics/rx/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, rustPlatform, fetchFromGitHub, makeWrapper
 , cmake, pkg-config
-, xorg ? null
-, libGL ? null }:
+, xorg
+, libGL }:
 
 with lib;
 
diff --git a/pkgs/applications/graphics/sane/frontends.nix b/pkgs/applications/graphics/sane/frontends.nix
index c0945242096f..5621ae2b3044 100644
--- a/pkgs/applications/graphics/sane/frontends.nix
+++ b/pkgs/applications/graphics/sane/frontends.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, sane-backends, libX11, gtk2, pkg-config, libusb-compat-0_1 ? null }:
+{ lib, stdenv, fetchurl, sane-backends, libX11, gtk2, pkg-config, libusb-compat-0_1 }:
 
 stdenv.mkDerivation rec {
   pname = "sane-frontends";
diff --git a/pkgs/applications/graphics/sane/xsane.nix b/pkgs/applications/graphics/sane/xsane.nix
index 1deaab4dfe53..1cdfb06353c4 100644
--- a/pkgs/applications/graphics/sane/xsane.nix
+++ b/pkgs/applications/graphics/sane/xsane.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, sane-backends, sane-frontends, libX11, gtk2, pkg-config, libpng
-, libusb-compat-0_1 ? null
-, gimpSupport ? false, gimp ? null
+, libusb-compat-0_1
+, gimpSupport ? false, gimp
 }:
 
 assert gimpSupport -> gimp != null;
diff --git a/pkgs/applications/kde/okular.nix b/pkgs/applications/kde/okular.nix
index 12537eba270a..c4bb20c8f2a9 100644
--- a/pkgs/applications/kde/okular.nix
+++ b/pkgs/applications/kde/okular.nix
@@ -1,7 +1,7 @@
 {
   stdenv, mkDerivation, lib,
   extra-cmake-modules, kdoctools,
-  breeze-icons, chmlib ? null, discount, djvulibre, ebook_tools, kactivities,
+  breeze-icons, chmlib, discount, djvulibre, ebook_tools, kactivities,
   karchive, kbookmarks, kcompletion, kconfig, kconfigwidgets, kcoreaddons,
   kdbusaddons, kdegraphics-mobipocket, kiconthemes, kjs, khtml, kio, kparts,
   kpty, kpurpose, kwallet, kwindowsystem, libkexiv2, libspectre, libzip, phonon, poppler,
diff --git a/pkgs/applications/misc/audio/sox/default.nix b/pkgs/applications/misc/audio/sox/default.nix
index 9baf2d4d2f24..cbc046773580 100644
--- a/pkgs/applications/misc/audio/sox/default.nix
+++ b/pkgs/applications/misc/audio/sox/default.nix
@@ -1,17 +1,17 @@
 { config, lib, stdenv, fetchurl, pkg-config, CoreAudio
-, enableAlsa ? true, alsa-lib ? null
-, enableLibao ? true, libao ? null
-, enableLame ? config.sox.enableLame or false, lame ? null
-, enableLibmad ? true, libmad ? null
-, enableLibogg ? true, libogg ? null, libvorbis ? null
-, enableOpusfile ? true, opusfile ? null
-, enableFLAC ? true, flac ? null
-, enablePNG ? true, libpng ? null
-, enableLibsndfile ? true, libsndfile ? null
-, enableWavpack ? true, wavpack ? null
+, enableAlsa ? true, alsa-lib
+, enableLibao ? true, libao
+, enableLame ? config.sox.enableLame or false, lame
+, enableLibmad ? true, libmad
+, enableLibogg ? true, libogg, libvorbis
+, enableOpusfile ? true, opusfile
+, enableFLAC ? true, flac
+, enablePNG ? true, libpng
+, enableLibsndfile ? true, libsndfile
+, enableWavpack ? true, wavpack
 # amrnb and amrwb are unfree, disabled by default
-, enableAMR ? false, amrnb ? null, amrwb ? null
-, enableLibpulseaudio ? true, libpulseaudio ? null
+, enableAMR ? false, amrnb, amrwb
+, enableLibpulseaudio ? true, libpulseaudio
 }:
 
 with lib;
diff --git a/pkgs/applications/misc/bemenu/default.nix b/pkgs/applications/misc/bemenu/default.nix
index 123d839341d6..68429c29efec 100644
--- a/pkgs/applications/misc/bemenu/default.nix
+++ b/pkgs/applications/misc/bemenu/default.nix
@@ -1,8 +1,8 @@
 { stdenv, lib, fetchFromGitHub, cairo, libxkbcommon
 , pango, fribidi, harfbuzz, pcre, pkg-config
-, ncursesSupport ? true, ncurses ? null
-, waylandSupport ? true, wayland ? null, wayland-protocols ? null
-, x11Support ? true, xorg ? null
+, ncursesSupport ? true, ncurses
+, waylandSupport ? true, wayland, wayland-protocols
+, x11Support ? true, xorg
 }:
 
 assert ncursesSupport -> ncurses != null;
diff --git a/pkgs/applications/misc/diff-pdf/default.nix b/pkgs/applications/misc/diff-pdf/default.nix
index 186826e6f7d4..1eb08f0d3626 100644
--- a/pkgs/applications/misc/diff-pdf/default.nix
+++ b/pkgs/applications/misc/diff-pdf/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, automake, pkg-config, cairo, poppler, wxGTK ? null, wxmac ? null, darwin ? null }:
+{ lib, stdenv, fetchFromGitHub, autoconf, automake, pkg-config, cairo, poppler, wxGTK, wxmac, darwin }:
 
 let
   wxInputs =
diff --git a/pkgs/applications/misc/gcalcli/default.nix b/pkgs/applications/misc/gcalcli/default.nix
index 90b4883ec290..7c267c2953db 100644
--- a/pkgs/applications/misc/gcalcli/default.nix
+++ b/pkgs/applications/misc/gcalcli/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub, python3
-, libnotify ? null }:
+, libnotify }:
 
 with python3.pkgs;
 
diff --git a/pkgs/applications/misc/memo/default.nix b/pkgs/applications/misc/memo/default.nix
index 885e5466f8b3..7ee173202b11 100644
--- a/pkgs/applications/misc/memo/default.nix
+++ b/pkgs/applications/misc/memo/default.nix
@@ -1,6 +1,6 @@
 { fetchFromGitHub, silver-searcher, tree, man, lib, stdenv,
   git,
-  pandocSupport ? true, pandoc ? null
+  pandocSupport ? true, pandoc
   , ... }:
 
 assert pandocSupport -> pandoc != null;
diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
index 745d03bb189e..fa0d93ca809f 100644
--- a/pkgs/applications/misc/onboard/default.nix
+++ b/pkgs/applications/misc/onboard/default.nix
@@ -2,7 +2,7 @@
 , lib
 , substituteAll
 , aspellWithDicts
-, at-spi2-core ? null
+, at-spi2-core
 , atspiSupport ? true
 , bash
 , glib
diff --git a/pkgs/applications/misc/vifm/default.nix b/pkgs/applications/misc/vifm/default.nix
index 531c108cdbf9..26537784e5e1 100644
--- a/pkgs/applications/misc/vifm/default.nix
+++ b/pkgs/applications/misc/vifm/default.nix
@@ -4,7 +4,7 @@
 , util-linux, file, which, groff
 
   # adds support for handling removable media (vifm-media). Linux only!
-, mediaSupport ? false, python3 ? null, udisks2 ? null, lib ? null
+, mediaSupport ? false, python3, udisks2, lib
 }:
 
 let isFullPackage = mediaSupport;
diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
index e57fb75c11f1..3d570b8ecbfc 100644
--- a/pkgs/applications/misc/xpdf/default.nix
+++ b/pkgs/applications/misc/xpdf/default.nix
@@ -2,8 +2,8 @@
 , enablePDFtoPPM ? true
 , enablePrinting ? true
 , lib, stdenv, fetchzip, cmake, makeDesktopItem
-, zlib, libpng, cups ? null, freetype ? null
-, qtbase ? null, qtsvg ? null, wrapQtAppsHook
+, zlib, libpng, cups, freetype
+, qtbase, qtsvg, wrapQtAppsHook
 }:
 
 assert enableGUI -> qtbase != null && qtsvg != null && freetype != null;
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 6daafc204eb8..0347429f85ff 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -23,14 +23,14 @@
 , curl
 
 # optional dependencies
-, libgcrypt ? null # gnomeSupport || cupsSupport
+, libgcrypt # gnomeSupport || cupsSupport
 
 # package customization
-, gnomeSupport ? false, gnome2 ? null
-, gnomeKeyringSupport ? false, libgnome-keyring3 ? null
+, gnomeSupport ? false, gnome2
+, gnomeKeyringSupport ? false, libgnome-keyring3
 , proprietaryCodecs ? true
 , cupsSupport ? true
-, pulseSupport ? false, libpulseaudio ? null
+, pulseSupport ? false, libpulseaudio
 , ungoogled ? false, ungoogled-chromium
 
 , channel
diff --git a/pkgs/applications/networking/browsers/elinks/default.nix b/pkgs/applications/networking/browsers/elinks/default.nix
index df9fc3f822cd..c468abac4dad 100644
--- a/pkgs/applications/networking/browsers/elinks/default.nix
+++ b/pkgs/applications/networking/browsers/elinks/default.nix
@@ -2,9 +2,9 @@
 , brotli, zstd, xz, openssl, autoreconfHook, gettext, pkg-config, libev
 , gpm, libidn, tre, expat
 , # Incompatible licenses, LGPLv3 - GPLv2
-  enableGuile        ? false,                                         guile ? null
-, enablePython       ? false,                                         python ? null
-, enablePerl         ? (stdenv.hostPlatform == stdenv.buildPlatform), perl ? null
+  enableGuile        ? false,                                         guile
+, enablePython       ? false,                                         python
+, enablePerl         ? (stdenv.hostPlatform == stdenv.buildPlatform), perl
 # re-add javascript support when upstream supports modern spidermonkey
 }:
 
diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index 61d304becfd8..0c2c9093c68f 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -32,7 +32,7 @@
 , channel ? "stable"
 
 # Necessary for USB audio devices.
-, pulseSupport ? true, libpulseaudio ? null
+, pulseSupport ? true, libpulseaudio
 
 # Only needed for getting information about upstream binaries
 , chromium
diff --git a/pkgs/applications/networking/browsers/lynx/default.nix b/pkgs/applications/networking/browsers/lynx/default.nix
index 713f934f7789..2695dde9ac70 100644
--- a/pkgs/applications/networking/browsers/lynx/default.nix
+++ b/pkgs/applications/networking/browsers/lynx/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, buildPackages
 , fetchurl, pkg-config, ncurses, gzip
-, sslSupport ? true, openssl ? null
+, sslSupport ? true, openssl
 , nukeReferences
 }:
 
diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 9e8dec561791..fa7708871bc9 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchurl, fetchzip, python3
 , mkDerivationWith, wrapQtAppsHook, wrapGAppsHook, qtbase, qtwebengine, glib-networking
 , asciidoc, docbook_xml_dtd_45, docbook_xsl, libxml2, pipewire_0_2
-, libxslt, gst_all_1 ? null
+, libxslt, gst_all_1
 , withPdfReader      ? true
 , withMediaPlayback  ? true
 , backend            ? "webengine"
diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
index 2a4dc9e389ab..3df4d4889aaa 100644
--- a/pkgs/applications/networking/browsers/w3m/default.nix
+++ b/pkgs/applications/networking/browsers/w3m/default.nix
@@ -1,9 +1,9 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch
 , ncurses, boehmgc, gettext, zlib
-, sslSupport ? true, openssl ? null
-, graphicsSupport ? !stdenv.isDarwin, imlib2 ? null
-, x11Support ? graphicsSupport, libX11 ? null
-, mouseSupport ? !stdenv.isDarwin, gpm-ncurses ? null
+, sslSupport ? true, openssl
+, graphicsSupport ? !stdenv.isDarwin, imlib2
+, x11Support ? graphicsSupport, libX11
+, mouseSupport ? !stdenv.isDarwin, gpm-ncurses
 , perl, man, pkg-config, buildPackages, w3m
 }:
 
diff --git a/pkgs/applications/networking/instant-messengers/centerim/default.nix b/pkgs/applications/networking/instant-messengers/centerim/default.nix
index 78178f0021e2..8efbbddf82a9 100644
--- a/pkgs/applications/networking/instant-messengers/centerim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/centerim/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, gnused, openssl, curl, ncurses, libjpeg
-, withGpg ? true, gpgme ? null}:
+, withGpg ? true, gpgme}:
 
 stdenv.mkDerivation rec {
   version = "5.0.1";
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index b5bdef03db73..683cb48ac402 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -5,10 +5,10 @@
 , libXScrnSaver, avahi, dbus, dbus-glib, intltool, libidn
 , lib, python3, libICE, libXext, libSM
 , libgnt, ncurses
-, cyrus_sasl ? null
-, openssl ? null
-, gnutls ? null
-, libgcrypt ? null
+, cyrus_sasl
+, openssl
+, gnutls
+, libgcrypt
 , plugins, symlinkJoin
 }:
 
diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index 9d8a0d68e756..86059ff3f632 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -2,12 +2,12 @@
 , glibcLocales, expect, ncurses, libotr, curl, readline, libuuid
 , cmocka, libmicrohttpd, expat, sqlite, libmesode, autoconf-archive
 
-, autoAwaySupport ? true,       libXScrnSaver ? null, libX11 ? null
-, notifySupport ? true,         libnotify ? null, gdk-pixbuf ? null
-, traySupport ? true,           gtk2 ? null
-, pgpSupport ? true,            gpgme ? null
-, pythonPluginSupport ? true,   python ? null
-, omemoSupport ? true,          libsignal-protocol-c ? null, libgcrypt ? null
+, autoAwaySupport ? true,       libXScrnSaver, libX11
+, notifySupport ? true,         libnotify, gdk-pixbuf
+, traySupport ? true,           gtk2
+, pgpSupport ? true,            gpgme
+, pythonPluginSupport ? true,   python
+, omemoSupport ? true,          libsignal-protocol-c, libgcrypt
 }:
 
 assert autoAwaySupport     -> libXScrnSaver != null && libX11 != null;
diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 048d40082daa..731865e8dfe4 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, makeWrapper, makeDesktopItem, zlib, glib, libpng, freetype, openssl
 , xorg, fontconfig, qtbase, qtwebengine, qtwebchannel, qtsvg, qtwebsockets, xkeyboard_config
-, alsa-lib, libpulseaudio ? null, libredirect, quazip, which, unzip, llvmPackages, writeShellScriptBin
+, alsa-lib, libpulseaudio, libredirect, quazip, which, unzip, llvmPackages, writeShellScriptBin
 }:
 
 let
diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 087754775bd4..f0705e46290d 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -23,7 +23,7 @@
 , pciutils
 , procps
 , util-linux
-, pulseaudioSupport ? true, libpulseaudio ? null
+, pulseaudioSupport ? true, libpulseaudio
 }:
 
 assert pulseaudioSupport -> libpulseaudio != null;
diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
index 4401a0a7df80..a580359a7907 100644
--- a/pkgs/applications/networking/mailreaders/astroid/default.nix
+++ b/pkgs/applications/networking/mailreaders/astroid/default.nix
@@ -3,7 +3,7 @@
 , gtkmm3, libpeas, gsettings-desktop-schemas, gobject-introspection, python3
 
 # vim to be used, should support the GUI mode.
-, vim ? vim_configurable.override { features = "normal"; gui = "auto"; }
+, vim
 
 # additional python3 packages to be available within plugins
 , extraPythonPackages ? []
diff --git a/pkgs/applications/networking/mailreaders/mutt/default.nix b/pkgs/applications/networking/mailreaders/mutt/default.nix
index 0c2ffdc7fffc..f5ed7a287f6f 100644
--- a/pkgs/applications/networking/mailreaders/mutt/default.nix
+++ b/pkgs/applications/networking/mailreaders/mutt/default.nix
@@ -1,10 +1,10 @@
 { lib, stdenv, fetchurl, fetchpatch, ncurses, which, perl
-, gdbm ? null
-, openssl ? null
-, cyrus_sasl ? null
-, gnupg ? null
-, gpgme ? null
-, libkrb5 ? null
+, gdbm
+, openssl
+, cyrus_sasl
+, gnupg
+, gpgme
+, libkrb5
 , headerCache  ? true
 , sslSupport   ? true
 , saslSupport  ? true
diff --git a/pkgs/applications/networking/mailreaders/sylpheed/default.nix b/pkgs/applications/networking/mailreaders/sylpheed/default.nix
index 9a65bec21c20..f8eaf1e3283a 100644
--- a/pkgs/applications/networking/mailreaders/sylpheed/default.nix
+++ b/pkgs/applications/networking/mailreaders/sylpheed/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, gtk2, openssl ? null, gpgme ? null
+{ lib, stdenv, fetchurl, pkg-config, gtk2, openssl, gpgme
 , gpgSupport ? true, sslSupport ? true, fetchpatch }:
 
 assert gpgSupport -> gpgme != null;
diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
index d8f53f4b2566..f98b4553b397 100644
--- a/pkgs/applications/networking/msmtp/default.nix
+++ b/pkgs/applications/networking/msmtp/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchurl, autoreconfHook, pkg-config, texinfo
 , netcat-gnu, gnutls, gsasl, libidn2, Security
-, withKeyring ? true, libsecret ? null
-, systemd ? null }:
+, withKeyring ? true, libsecret
+, systemd }:
 
 let
   tester = "n"; # {x| |p|P|n|s}
diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
index bd4fafed1119..f859b2bc779e 100644
--- a/pkgs/applications/networking/p2p/qbittorrent/default.nix
+++ b/pkgs/applications/networking/p2p/qbittorrent/default.nix
@@ -1,9 +1,9 @@
 { mkDerivation, lib, fetchFromGitHub, makeWrapper, pkg-config
 , boost, libtorrent-rasterbar, qtbase, qttools, qtsvg
 , debugSupport ? false
-, guiSupport ? true, dbus ? null # GUI (disable to run headless)
+, guiSupport ? true, dbus # GUI (disable to run headless)
 , webuiSupport ? true # WebUI
-, trackerSearch ? true, python3 ? null
+, trackerSearch ? true, python3
 }:
 
 assert guiSupport -> (dbus != null);
diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
index dfbe66ac8562..11afe9d0c5cb 100644
--- a/pkgs/applications/networking/p2p/tremc/default.nix
+++ b/pkgs/applications/networking/p2p/tremc/default.nix
@@ -1,13 +1,11 @@
 { lib, stdenv, fetchFromGitHub, python3Packages
 , x11Support ? !stdenv.isDarwin
-, xclip ? null
-, pbcopy ? null
+, xclip
 , useGeoIP ? false # Require /var/lib/geoip-databases/GeoIP.dat
 }:
 let
   wrapperPath = with lib; makeBinPath (
-    optional x11Support xclip ++
-    optional stdenv.isDarwin pbcopy
+    optional x11Support xclip
   );
 in
 python3Packages.buildPythonApplication rec {
diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index d9bc78bb2fe1..e0b5d454adeb 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, pkg-config, pcre, perl, flex, bison, gettext, libpcap, libnl, c-ares
 , gnutls, libgcrypt, libgpgerror, geoip, openssl, lua5, python3, libcap, glib
 , libssh, nghttp2, zlib, cmake, makeWrapper
-, withQt ? true, qt5 ? null
+, withQt ? true, qt5
 , ApplicationServices, SystemConfiguration, gmp
 }:
 
diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 54417e6ef4b7..ee55263bcb87 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -1,9 +1,9 @@
 { lib, stdenv, fetchurl, perl, libiconv, zlib, popt
-, enableACLs ? lib.meta.availableOn stdenv.hostPlatform acl, acl ? null
-, enableLZ4 ? true, lz4 ? null
-, enableOpenSSL ? true, openssl ? null
-, enableXXHash ? true, xxHash ? null
-, enableZstd ? true, zstd ? null
+, enableACLs ? lib.meta.availableOn stdenv.hostPlatform acl, acl
+, enableLZ4 ? true, lz4
+, enableOpenSSL ? true, openssl
+, enableXXHash ? true, xxHash
+, enableZstd ? true, zstd
 , enableCopyDevicesPatch ? false
 , nixosTests
 }:
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 1c5327ebc6ce..504af6e482e3 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -15,9 +15,9 @@
 , gnome, glib, ncurses, epoxy, gpgme
 , langs ? [ "ca" "cs" "da" "de" "en-GB" "en-US" "eo" "es" "fr" "hu" "it" "ja" "nl" "pl" "pt" "pt-BR" "ro" "ru" "sl" "zh-CN" ]
 , withHelp ? true
-, kdeIntegration ? false, mkDerivation ? null, qtbase ? null, qtx11extras ? null
-, ki18n ? null, kconfig ? null, kcoreaddons ? null, kio ? null, kwindowsystem ? null
-, wrapQtAppsHook ? null
+, kdeIntegration ? false, mkDerivation, qtbase, qtx11extras
+, ki18n, kconfig, kcoreaddons, kio, kwindowsystem
+, wrapQtAppsHook
 , variant ? "fresh"
 } @ args:
 
diff --git a/pkgs/applications/radio/dsd/default.nix b/pkgs/applications/radio/dsd/default.nix
index 35a3e9f44bb2..d71fb5c6a09b 100644
--- a/pkgs/applications/radio/dsd/default.nix
+++ b/pkgs/applications/radio/dsd/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake
 , mbelib, libsndfile, itpp
-, portaudioSupport ? true, portaudio ? null
+, portaudioSupport ? true, portaudio
 }:
 
 assert portaudioSupport -> portaudio != null;
diff --git a/pkgs/applications/science/biology/samtools/default.nix b/pkgs/applications/science/biology/samtools/default.nix
index 20d9565bce44..ed6bb5f32ebc 100644
--- a/pkgs/applications/science/biology/samtools/default.nix
+++ b/pkgs/applications/science/biology/samtools/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, zlib, htslib, perl, ncurses ? null }:
+{ lib, stdenv, fetchurl, zlib, htslib, perl, ncurses }:
 
 stdenv.mkDerivation rec {
   pname = "samtools";
diff --git a/pkgs/applications/science/chemistry/gwyddion/default.nix b/pkgs/applications/science/chemistry/gwyddion/default.nix
index 43007cb1f0f5..1e5ffd91a0d8 100644
--- a/pkgs/applications/science/chemistry/gwyddion/default.nix
+++ b/pkgs/applications/science/chemistry/gwyddion/default.nix
@@ -1,17 +1,17 @@
 { lib, stdenv, fetchurl, gtk2, pkg-config, fftw, file,
-  pythonSupport ? false, pythonPackages ? null,
-  gnome2 ? null,
-  openexrSupport ? true, openexr ? null,
-  libzipSupport ? true, libzip ? null,
-  libxml2Support ? true, libxml2 ? null,
-  libwebpSupport ? true, libwebp ? null,
+  pythonSupport ? false, pythonPackages,
+  gnome2,
+  openexrSupport ? true, openexr,
+  libzipSupport ? true, libzip,
+  libxml2Support ? true, libxml2,
+  libwebpSupport ? true, libwebp,
   # libXmu is not used if libunique is.
-  libXmuSupport ? false, xorg ? null,
-  libxsltSupport ? true, libxslt ? null,
-  fitsSupport ? true, cfitsio ? null,
-  zlibSupport ? true, zlib ? null,
-  libuniqueSupport ? true, libunique ? null,
-  libpngSupport ? true, libpng ? null,
+  libXmuSupport ? false, xorg,
+  libxsltSupport ? true, libxslt,
+  fitsSupport ? true, cfitsio,
+  zlibSupport ? true, zlib,
+  libuniqueSupport ? true, libunique,
+  libpngSupport ? true, libpng,
   openglSupport ? !stdenv.isDarwin
 }:
 
diff --git a/pkgs/applications/science/electronics/openems/default.nix b/pkgs/applications/science/electronics/openems/default.nix
index 64afe3222c2d..b353b2302720 100644
--- a/pkgs/applications/science/electronics/openems/default.nix
+++ b/pkgs/applications/science/electronics/openems/default.nix
@@ -15,11 +15,11 @@
 , withQcsxcad ? true
 , withMPI ? false
 , withHyp2mat ? true
-, qcsxcad ? null
-, hyp2mat ? null
+, libsForQt5
+, hyp2mat
 }:
 
-assert withQcsxcad -> qcsxcad != null;
+assert withQcsxcad -> libsForQt5.qcsxcad != null;
 assert withHyp2mat -> hyp2mat != null;
 
 stdenv.mkDerivation {
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     zlib
     csxcad
     (octave.override { inherit hdf5; }) ]
-    ++ lib.optionals withQcsxcad [ qcsxcad ]
+    ++ lib.optionals withQcsxcad [ libsForQt5.qcsxcad ]
     ++ lib.optionals withMPI [ mpi ]
     ++ lib.optionals withHyp2mat [ hyp2mat ];
 
diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index cd19b9a94424..4b0e912fd2d2 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -10,7 +10,7 @@
 , ocamlPackages_4_05, ocamlPackages_4_09, ocamlPackages_4_10, ncurses
 , buildIde ? true
 , glib, gnome, wrapGAppsHook
-, csdp ? null
+, csdp
 , version, coq-version ? null,
 }@args:
 let lib' = lib; in
diff --git a/pkgs/applications/science/machine-learning/shogun/default.nix b/pkgs/applications/science/machine-learning/shogun/default.nix
index 47b826078f24..8f5ff4b9183e 100644
--- a/pkgs/applications/science/machine-learning/shogun/default.nix
+++ b/pkgs/applications/science/machine-learning/shogun/default.nix
@@ -6,8 +6,8 @@
 # libraries
 , libarchive, libxml2
 # extra support
-, pythonSupport ? true, pythonPackages ? null
-, opencvSupport ? false, opencv ? null
+, pythonSupport ? true, pythonPackages
+, opencvSupport ? false, opencv
 }:
 
 assert pythonSupport -> pythonPackages != null;
diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
index 01f086c92c75..b0ec2d95ad69 100644
--- a/pkgs/applications/science/math/maxima/default.nix
+++ b/pkgs/applications/science/math/maxima/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, fetchpatch, sbcl, texinfo, perl, python, makeWrapper, autoreconfHook
-, rlwrap ? null, tk ? null, gnuplot ? null, ecl ? null, ecl-fasl ? false
+, rlwrap, tk, gnuplot, ecl, ecl-fasl ? false
 }:
 
 let
diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
index 2e34f2d15d25..fe4a4a19ba33 100644
--- a/pkgs/applications/science/misc/openmvg/default.nix
+++ b/pkgs/applications/science/misc/openmvg/default.nix
@@ -1,9 +1,9 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, cmake
-, libjpeg ? null
-, zlib ? null
-, libpng ? null
-, eigen ? null
-, libtiff ? null
+, libjpeg
+, zlib
+, libpng
+, eigen
+, libtiff
 , enableExamples ? false
 , enableDocs ? false }:
 
diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
index 4c4cedd5a12c..4fc4fd25ea06 100644
--- a/pkgs/applications/version-management/pijul/default.nix
+++ b/pkgs/applications/version-management/pijul/default.nix
@@ -8,7 +8,7 @@
 , zstd
 , darwin
 , gitImportSupport ? true
-, libgit2 ? null
+, libgit2
 }:
 
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
index 133840e066bb..d0c0f20e44d5 100644
--- a/pkgs/applications/video/aegisub/default.nix
+++ b/pkgs/applications/video/aegisub/default.nix
@@ -21,22 +21,22 @@
 , zlib
 
 , spellcheckSupport ? true
-, hunspell ? null
+, hunspell
 
 , automationSupport ? true
-, lua ? null
+, lua
 
 , openalSupport ? false
-, openal ? null
+, openal
 
 , alsaSupport ? stdenv.isLinux
-, alsa-lib ? null
+, alsa-lib
 
 , pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
-, libpulseaudio ? null
+, libpulseaudio
 
 , portaudioSupport ? false
-, portaudio ? null
+, portaudio
 }:
 
 assert spellcheckSupport -> (hunspell != null);
diff --git a/pkgs/applications/video/dvdstyler/default.nix b/pkgs/applications/video/dvdstyler/default.nix
index 81f3cac73e19..120e22e584b4 100644
--- a/pkgs/applications/video/dvdstyler/default.nix
+++ b/pkgs/applications/video/dvdstyler/default.nix
@@ -19,10 +19,10 @@
 , xmlto
 , zip
 
-, dvdisasterSupport ? true, dvdisaster ? null
-, thumbnailSupport ? true, libgnomeui ? null
-, udevSupport ? true, udev ? null
-, dbusSupport ? true, dbus ? null
+, dvdisasterSupport ? true, dvdisaster
+, thumbnailSupport ? true, libgnomeui
+, udevSupport ? true, udev
+, dbusSupport ? true, dbus
 }:
 
 let
diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index 5007f7419aeb..b1a642880441 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -20,28 +20,28 @@
   # Optical media
   libdvdread, libdvdnav, libdvdcss, libbluray,
   # Darwin-specific
-  AudioToolbox ? null,
-  Foundation ? null,
-  libobjc ? null,
-  VideoToolbox ? null,
+  AudioToolbox,
+  Foundation,
+  libobjc,
+  VideoToolbox,
   # GTK
   # NOTE: 2019-07-19: The gtk3 package has a transitive dependency on dbus,
   # which in turn depends on systemd. systemd is not supported on Darwin, so
   # for now we disable GTK GUI support on Darwin. (It may be possible to remove
   # this restriction later.)
-  useGtk ? !stdenv.isDarwin, wrapGAppsHook ? null,
-  intltool ? null,
-  glib ? null,
-  gtk3 ? null,
-  libappindicator-gtk3 ? null,
-  libnotify ? null,
-  gst_all_1 ? null,
-  dbus-glib ? null,
-  udev ? null,
-  libgudev ? null,
-  hicolor-icon-theme ? null,
+  useGtk ? !stdenv.isDarwin, wrapGAppsHook,
+  intltool,
+  glib,
+  gtk3,
+  libappindicator-gtk3,
+  libnotify,
+  gst_all_1,
+  dbus-glib,
+  udev,
+  libgudev,
+  hicolor-icon-theme,
   # FDK
-  useFdk ? false, fdk_aac ? null
+  useFdk ? false, fdk_aac
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index c31eb244c52c..72ef5f5ce7b9 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -29,7 +29,7 @@
 , usbSupport  ? false, libusb-compat-0_1
 , vdpauSupport ? true, libvdpau
 , waylandSupport ? false, wayland, wayland-protocols
-, waylandpp ?  null, libxkbcommon
+, waylandpp, libxkbcommon
 , gbmSupport ? false, mesa, libinput
 , buildPackages
 }:
diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
index 23bad049d6f8..b112570ceadf 100644
--- a/pkgs/applications/video/mkvtoolnix/default.nix
+++ b/pkgs/applications/video/mkvtoolnix/default.nix
@@ -2,9 +2,9 @@
 , ruby, docbook_xsl, file, xdg-utils, gettext, expat, boost, libebml, zlib
 , fmt, libmatroska, libogg, libvorbis, flac, libxslt, cmark, pcre2
 , withGUI ? true
-  , qtbase ? null
-  , qtmultimedia ? null
-  , wrapQtAppsHook ? null
+  , qtbase
+  , qtmultimedia
+  , wrapQtAppsHook
 }:
 
 assert withGUI -> qtbase != null && qtmultimedia != null && wrapQtAppsHook != null;
diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index 1e439f57ef7b..0fea686017d8 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -1,32 +1,32 @@
 { config, lib, stdenv, fetchurl, pkg-config, freetype, yasm, ffmpeg
-, aalibSupport ? true, aalib ? null
-, fontconfigSupport ? true, fontconfig ? null, freefont_ttf ? null
-, fribidiSupport ? true, fribidi ? null
-, x11Support ? true, libX11 ? null, libXext ? null, libGLU, libGL ? null
-, xineramaSupport ? true, libXinerama ? null
-, xvSupport ? true, libXv ? null
-, alsaSupport ? stdenv.isLinux, alsa-lib ? null
-, screenSaverSupport ? true, libXScrnSaver ? null
-, vdpauSupport ? false, libvdpau ? null
-, cddaSupport ? !stdenv.isDarwin, cdparanoia ? null
-, dvdnavSupport ? !stdenv.isDarwin, libdvdnav ? null
-, dvdreadSupport ? true, libdvdread ? null
-, bluraySupport ? true, libbluray ? null
-, amrSupport ? false, amrnb ? null, amrwb ? null
-, cacaSupport ? true, libcaca ? null
-, lameSupport ? true, lame ? null
-, speexSupport ? true, speex ? null
-, theoraSupport ? true, libtheora ? null
-, x264Support ? false, x264 ? null
-, jackaudioSupport ? false, libjack2 ? null
-, pulseSupport ? config.pulseaudio or false, libpulseaudio ? null
-, bs2bSupport ? false, libbs2b ? null
-, v4lSupport ? false, libv4l ? null
+, aalibSupport ? true, aalib
+, fontconfigSupport ? true, fontconfig, freefont_ttf
+, fribidiSupport ? true, fribidi
+, x11Support ? true, libX11, libXext, libGLU, libGL
+, xineramaSupport ? true, libXinerama
+, xvSupport ? true, libXv
+, alsaSupport ? stdenv.isLinux, alsa-lib
+, screenSaverSupport ? true, libXScrnSaver
+, vdpauSupport ? false, libvdpau
+, cddaSupport ? !stdenv.isDarwin, cdparanoia
+, dvdnavSupport ? !stdenv.isDarwin, libdvdnav
+, dvdreadSupport ? true, libdvdread
+, bluraySupport ? true, libbluray
+, amrSupport ? false, amrnb, amrwb
+, cacaSupport ? true, libcaca
+, lameSupport ? true, lame
+, speexSupport ? true, speex
+, theoraSupport ? true, libtheora
+, x264Support ? false, x264
+, jackaudioSupport ? false, libjack2
+, pulseSupport ? config.pulseaudio or false, libpulseaudio
+, bs2bSupport ? false, libbs2b
+, v4lSupport ? false, libv4l
 # For screenshots
-, libpngSupport ? true, libpng ? null
-, libjpegSupport ? true, libjpeg ? null
+, libpngSupport ? true, libpng
+, libjpegSupport ? true, libjpeg
 , useUnfreeCodecs ? false
-, darwin ? null
+, darwin
 , buildPackages
 }:
 
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 3bde15430579..beffaacfdc9a 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -1,59 +1,59 @@
 { config, lib, stdenv, fetchFromGitHub, fetchpatch
 , addOpenGLRunpath, docutils, perl, pkg-config, python3, wafHook, which
 , ffmpeg, freefont_ttf, freetype, libass, libpthreadstubs, mujs
-, nv-codec-headers, lua, libuchardet, libiconv ? null
+, nv-codec-headers, lua, libuchardet, libiconv
 , CoreFoundation, Cocoa, CoreAudio, MediaPlayer
 
 , waylandSupport ? stdenv.isLinux
-  , wayland           ? null
-  , wayland-protocols ? null
-  , libxkbcommon      ? null
+  , wayland
+  , wayland-protocols
+  , libxkbcommon
 
 , x11Support ? stdenv.isLinux
-  , libGLU, libGL ? null
-  , libX11          ? null
-  , libXext         ? null
-  , libXxf86vm      ? null
-  , libXrandr       ? null
+  , libGLU, libGL
+  , libX11
+  , libXext
+  , libXxf86vm
+  , libXrandr
 
 , cddaSupport ? false
-  , libcdio          ? null
-  , libcdio-paranoia ? null
+  , libcdio
+  , libcdio-paranoia
 
 , vulkanSupport ? stdenv.isLinux
-  , libplacebo     ? null
-  , shaderc        ? null
-  , vulkan-headers ? null
-  , vulkan-loader  ? null
+  , libplacebo
+  , shaderc
+  , vulkan-headers
+  , vulkan-loader
 
 , drmSupport ? stdenv.isLinux
-  , libdrm ? null
-  , mesa   ? null
-
-, alsaSupport        ? stdenv.isLinux, alsa-lib       ? null
-, archiveSupport     ? true,           libarchive    ? null
-, bluraySupport      ? true,           libbluray     ? null
-, bs2bSupport        ? true,           libbs2b       ? null
-, cacaSupport        ? true,           libcaca       ? null
-, cmsSupport         ? true,           lcms2         ? null
-, dvdnavSupport      ? stdenv.isLinux, libdvdnav     ? null
-, jackaudioSupport   ? false,          libjack2      ? null
-, libpngSupport      ? true,           libpng        ? null
-, openalSupport      ? true,           openalSoft    ? null
-, pulseSupport       ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
-, rubberbandSupport  ? stdenv.isLinux, rubberband    ? null
-, screenSaverSupport ? true,           libXScrnSaver ? null
-, sdl2Support        ? true,           SDL2          ? null
-, sixelSupport       ? false,          libsixel      ? null
-, speexSupport       ? true,           speex         ? null
-, swiftSupport       ? false,          swift         ? null
-, theoraSupport      ? true,           libtheora     ? null
-, vaapiSupport       ? stdenv.isLinux, libva         ? null
-, vapoursynthSupport ? false,          vapoursynth   ? null
-, vdpauSupport       ? true,           libvdpau      ? null
-, xineramaSupport    ? stdenv.isLinux, libXinerama   ? null
-, xvSupport          ? stdenv.isLinux, libXv         ? null
-, zimgSupport        ? true,           zimg          ? null
+  , libdrm
+  , mesa
+
+, alsaSupport        ? stdenv.isLinux, alsa-lib
+, archiveSupport     ? true,           libarchive
+, bluraySupport      ? true,           libbluray
+, bs2bSupport        ? true,           libbs2b
+, cacaSupport        ? true,           libcaca
+, cmsSupport         ? true,           lcms2
+, dvdnavSupport      ? stdenv.isLinux, libdvdnav
+, jackaudioSupport   ? false,          libjack2
+, libpngSupport      ? true,           libpng
+, openalSupport      ? true,           openalSoft
+, pulseSupport       ? config.pulseaudio or stdenv.isLinux, libpulseaudio
+, rubberbandSupport  ? stdenv.isLinux, rubberband
+, screenSaverSupport ? true,           libXScrnSaver
+, sdl2Support        ? true,           SDL2
+, sixelSupport       ? false,          libsixel
+, speexSupport       ? true,           speex
+, swiftSupport       ? false,          swift
+, theoraSupport      ? true,           libtheora
+, vaapiSupport       ? stdenv.isLinux, libva
+, vapoursynthSupport ? false,          vapoursynth
+, vdpauSupport       ? true,           libvdpau
+, xineramaSupport    ? stdenv.isLinux, libXinerama
+, xvSupport          ? stdenv.isLinux, libXv
+, zimgSupport        ? true,           zimg
 }:
 
 with lib;
diff --git a/pkgs/applications/virtualization/8086tiny/default.nix b/pkgs/applications/virtualization/8086tiny/default.nix
index c58d488f5839..cce367a82cd7 100644
--- a/pkgs/applications/virtualization/8086tiny/default.nix
+++ b/pkgs/applications/virtualization/8086tiny/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub
-, localBios ? true, nasm ? null
-, sdlSupport ? true, SDL ? null }:
+, localBios ? true, nasm
+, sdlSupport ? true, SDL }:
 
 assert sdlSupport -> (SDL != null);
 
diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index aed59e05a980..81fe5c140263 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, edk2, util-linux, nasm, iasl
-, csmSupport ? false, seabios ? null
+, csmSupport ? false, seabios
 , secureBoot ? false
 , httpSupport ? false
 }:
diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 1d5044cd213d..08d897f56e21 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -3,7 +3,7 @@
 , gobject-introspection, libvirt-glib, system-libvirt
 , gsettings-desktop-schemas, libosinfo, gnome
 , gtksourceview4, docutils
-, spiceSupport ? true, spice-gtk ? null
+, spiceSupport ? true, spice-gtk
 , cpio, e2fsprogs, findutils, gzip
 , cdrtools
 }:
diff --git a/pkgs/applications/virtualization/virt-viewer/default.nix b/pkgs/applications/virtualization/virt-viewer/default.nix
index 4fd56e0cae33..b820b066aba7 100644
--- a/pkgs/applications/virtualization/virt-viewer/default.nix
+++ b/pkgs/applications/virtualization/virt-viewer/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, pkg-config, intltool, shared-mime-info, wrapGAppsHook
 , glib, gsettings-desktop-schemas, gtk-vnc, gtk3, libvirt, libvirt-glib, libxml2, vte
 , spiceSupport ? true
-, spice-gtk ? null, spice-protocol ? null, libcap ? null, gdbm ? null
+, spice-gtk, spice-protocol, libcap, gdbm
 }:
 
 assert spiceSupport ->
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 0bc3af364e6d..5897e27f8344 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -5,12 +5,12 @@
 , alsa-lib, curl, libvpx, nettools, dbus, substituteAll
 # If open-watcom-bin is not passed, VirtualBox will fall back to use
 # the shipped alternative sources (assembly).
-, open-watcom-bin ? null
+, open-watcom-bin
 , makeself, perl
-, javaBindings ? true, jdk ? null # Almost doesn't affect closure size
-, pythonBindings ? false, python3 ? null
-, extensionPack ? null, fakeroot ? null
-, pulseSupport ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
+, javaBindings ? true, jdk # Almost doesn't affect closure size
+, pythonBindings ? false, python3
+, extensionPack ? null, fakeroot
+, pulseSupport ? config.pulseaudio or stdenv.isLinux, libpulseaudio
 , enableHardening ? false
 , headless ? false
 , enable32bitGuests ? true
diff --git a/pkgs/applications/virtualization/xen/4.10.nix b/pkgs/applications/virtualization/xen/4.10.nix
index cb91d8505633..715f44e01018 100644
--- a/pkgs/applications/virtualization/xen/4.10.nix
+++ b/pkgs/applications/virtualization/xen/4.10.nix
@@ -3,7 +3,7 @@
 , withInternalQemu ? true
 , withInternalTraditionalQemu ? true
 , withInternalSeabios ? true
-, withSeabios ? !withInternalSeabios, seabios ? null
+, withSeabios ? !withInternalSeabios, seabios
 , withInternalOVMF ? false # FIXME: tricky to build
 , withOVMF ? false, OVMF
 , withLibHVM ? true
diff --git a/pkgs/applications/window-managers/cage/default.nix b/pkgs/applications/window-managers/cage/default.nix
index 963f86768832..f55b50890b41 100644
--- a/pkgs/applications/window-managers/cage/default.nix
+++ b/pkgs/applications/window-managers/cage/default.nix
@@ -2,7 +2,7 @@
 , meson, ninja, pkg-config, wayland-scanner, scdoc, makeWrapper
 , wlroots, wayland, wayland-protocols, pixman, libxkbcommon
 , systemd, libGL, libX11, mesa
-, xwayland ? null
+, xwayland
 , nixosTests
 }:
 
diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 598e78be2643..74edc1a36fbf 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -1,9 +1,9 @@
 { lib, stdenv, fetchurl, meson, ninja, pkg-config, wayland-scanner
 , wayland, libGL, mesa, libxkbcommon, cairo, libxcb
 , libXcursor, xlibsWrapper, udev, libdrm, mtdev, libjpeg, pam, dbus, libinput, libevdev
-, colord, lcms2, pipewire ? null
-, pango ? null, libunwind ? null, freerdp ? null, vaapi ? null, libva ? null
-, libwebp ? null, xwayland ? null, wayland-protocols
+, colord, lcms2, pipewire
+, pango, libunwind, freerdp, vaapi ? null, libva
+, libwebp, xwayland, wayland-protocols
 # beware of null defaults, as the parameters *are* supplied by callPackage by default
 }:
 
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 82d173697438..59221c302b07 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -8,7 +8,7 @@
 { name ? ""
 , lib
 , stdenvNoCC
-, bintools ? null, libc ? null, coreutils ? null, shell ? stdenvNoCC.shell, gnugrep ? null
+, bintools ? null, libc ? null, coreutils, shell ? stdenvNoCC.shell, gnugrep
 , netbsd ? null, netbsdCross ? null
 , sharedLibraryLoader ?
   if libc == null then
@@ -25,7 +25,7 @@
 , nativeTools, noLibc ? false, nativeLibc, nativePrefix ? ""
 , propagateDoc ? bintools != null && bintools ? man
 , extraPackages ? [], extraBuildCommands ? ""
-, buildPackages ? {}
+, buildPackages
 , targetPackages ? {}
 , useMacosReexportHack ? false
 
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 235d244a7c0d..6445c68c29a6 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -8,15 +8,15 @@
 { name ? ""
 , lib
 , stdenvNoCC
-, cc ? null, libc ? null, bintools, coreutils ? null, shell ? stdenvNoCC.shell
-, gccForLibs ? null
-, zlib ? null
+, cc, libc, bintools, coreutils, shell ? stdenvNoCC.shell
+, gccForLibs
+, zlib
 , nativeTools, noLibc ? false, nativeLibc, nativePrefix ? ""
 , propagateDoc ? cc != null && cc ? man
 , extraTools ? [], extraPackages ? [], extraBuildCommands ? ""
-, isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
-, buildPackages ? {}
-, libcxx ? null
+, isGNU ? false, isClang ? cc.isClang or false, gnugrep
+, buildPackages
+, libcxx
 }:
 
 with lib;
diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
index 82dececc124a..9c8aa3ceeb4c 100644
--- a/pkgs/build-support/fetchsvn/default.nix
+++ b/pkgs/build-support/fetchsvn/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenvNoCC, buildPackages
-, subversion, glibcLocales, sshSupport ? true, openssh ? null
+, subversion, glibcLocales, sshSupport ? true, openssh
 }:
 
 { url, rev ? "HEAD", md5 ? "", sha256 ? ""
diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
index 529be6e2a56e..8b3901242814 100644
--- a/pkgs/development/arduino/arduino-core/default.nix
+++ b/pkgs/development/arduino/arduino-core/default.nix
@@ -11,7 +11,7 @@
 , ncurses
 , readline
 , withGui ? false
-, gtk3 ? null
+, gtk3
 , wrapGAppsHook
 , withTeensyduino ? false
   /* Packages needed for Teensyduino */
diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index 5cd0609960df..510a4a379789 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -2,7 +2,7 @@
 , fpc, gtk2, glib, pango, atk, gdk-pixbuf
 , libXi, xorgproto, libX11, libXext
 , gdb, gnumake, binutils
-, withQt ? false, qtbase ? null, libqt5pas ? null, wrapQtAppsHook ? null
+, withQt ? false, qtbase, libqt5pas, wrapQtAppsHook
 }:
 
 # TODO:
diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
index 143681c2a5bb..8c09f5fc2629 100644
--- a/pkgs/development/compilers/gcc/10/default.nix
+++ b/pkgs/development/compilers/gcc/10/default.nix
@@ -15,23 +15,23 @@
   # we opt to always build everything unlike our usual policy.
   enableShared ? true
 , enableLTO ? true
-, texinfo ? null
-, perl ? null # optional, for texi2pod (then pod2man)
+, texinfo
+, perl # optional, for texi2pod (then pod2man)
 , gmp, mpfr, libmpc, gettext, which, patchelf
 , libelf                      # optional, for link-time optimizations (LTO)
-, isl ? null # optional, for the Graphite optimization framework.
-, zlib ? null
-, gnatboot ? null
+, isl # optional, for the Graphite optimization framework.
+, zlib
+, gnatboot
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
-, libcCross ? null
-, threadsCross ? null # for MinGW
+, libcCross
+, threadsCross # for MinGW
 , crossStageStatic ? false
 , # Strip kills static libs of other archs (hence no cross)
   stripped ? stdenv.hostPlatform.system == stdenv.buildPlatform.system
           && stdenv.targetPlatform.system == stdenv.hostPlatform.system
-, gnused ? null
+, gnused
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
 }:
diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
index 7efc9d589f98..07020ffa17cd 100644
--- a/pkgs/development/compilers/gcc/11/default.nix
+++ b/pkgs/development/compilers/gcc/11/default.nix
@@ -15,23 +15,23 @@
   # we opt to always build everything unlike our usual policy.
   enableShared ? true
 , enableLTO ? true
-, texinfo ? null
-, perl ? null # optional, for texi2pod (then pod2man)
+, texinfo
+, perl # optional, for texi2pod (then pod2man)
 , gmp, mpfr, libmpc, gettext, which, patchelf
 , libelf                      # optional, for link-time optimizations (LTO)
-, isl ? null # optional, for the Graphite optimization framework.
-, zlib ? null
-, gnatboot ? null
+, isl # optional, for the Graphite optimization framework.
+, zlib
+, gnatboot
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
-, libcCross ? null
-, threadsCross ? null # for MinGW
+, libcCross
+, threadsCross # for MinGW
 , crossStageStatic ? false
 , # Strip kills static libs of other archs (hence no cross)
   stripped ? stdenv.hostPlatform.system == stdenv.buildPlatform.system
           && stdenv.targetPlatform.system == stdenv.hostPlatform.system
-, gnused ? null
+, gnused
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
 }:
diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
index 98332290a078..f6f43a3e29f4 100644
--- a/pkgs/development/compilers/gcc/4.8/default.nix
+++ b/pkgs/development/compilers/gcc/4.8/default.nix
@@ -15,28 +15,28 @@
   # we opt to always build everything unlike our usual policy.
   enableShared ? true
 , enableLTO ? true
-, texinfo ? null
-, perl ? null # optional, for texi2pod (then pod2man); required for Java
+, texinfo
+, perl # optional, for texi2pod (then pod2man); required for Java
 , gmp, mpfr, libmpc, gettext, which, patchelf
 , libelf                      # optional, for link-time optimizations (LTO)
-, cloog ? null, isl ? null # optional, for the Graphite optimization framework.
-, zlib ? null, boehmgc ? null
-, zip ? null, unzip ? null, pkg-config ? null
-, gtk2 ? null, libart_lgpl ? null
-, libX11 ? null, libXt ? null, libSM ? null, libICE ? null, libXtst ? null
-, libXrender ? null, xorgproto ? null
-, libXrandr ? null, libXi ? null
+, cloog, isl # optional, for the Graphite optimization framework.
+, zlib, boehmgc
+, zip, unzip, pkg-config
+, gtk2, libart_lgpl ? null
+, libX11, libXt, libSM, libICE, libXtst
+, libXrender, xorgproto
+, libXrandr, libXi
 , x11Support ? langJava
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
-, libcCross ? null
-, threadsCross ? null # for MinGW
+, libcCross
+, threadsCross # for MinGW
 , crossStageStatic ? false
 , # Strip kills static libs of other archs (hence no cross)
   stripped ? stdenv.hostPlatform == stdenv.buildPlatform
           && stdenv.targetPlatform == stdenv.hostPlatform
-, gnused ? null
+, gnused
 , buildPackages
 }:
 
diff --git a/pkgs/development/compilers/gcc/4.9/default.nix b/pkgs/development/compilers/gcc/4.9/default.nix
index a15cb770fdfa..11cd63c19f77 100644
--- a/pkgs/development/compilers/gcc/4.9/default.nix
+++ b/pkgs/development/compilers/gcc/4.9/default.nix
@@ -15,28 +15,28 @@
   # we opt to always build everything unlike our usual policy.
   enableShared ? true
 , enableLTO ? true
-, texinfo ? null
-, perl ? null # optional, for texi2pod (then pod2man); required for Java
+, texinfo
+, perl # optional, for texi2pod (then pod2man); required for Java
 , gmp, mpfr, libmpc, gettext, which, patchelf
 , libelf                      # optional, for link-time optimizations (LTO)
-, cloog ? null, isl ? null # optional, for the Graphite optimization framework.
-, zlib ? null, boehmgc ? null
-, zip ? null, unzip ? null, pkg-config ? null
-, gtk2 ? null, libart_lgpl ? null
-, libX11 ? null, libXt ? null, libSM ? null, libICE ? null, libXtst ? null
-, libXrender ? null, xorgproto ? null
-, libXrandr ? null, libXi ? null
+, cloog, isl # optional, for the Graphite optimization framework.
+, zlib, boehmgc
+, zip, unzip, pkg-config
+, gtk2, libart_lgpl ? null
+, libX11, libXt, libSM, libICE, libXtst
+, libXrender, xorgproto
+, libXrandr, libXi
 , x11Support ? langJava
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
-, libcCross ? null
-, threadsCross ? null # for MinGW
+, libcCross
+, threadsCross # for MinGW
 , crossStageStatic ? false
 , # Strip kills static libs of other archs (hence no cross)
   stripped ? stdenv.hostPlatform == stdenv.buildPlatform
           && stdenv.targetPlatform == stdenv.hostPlatform
-, gnused ? null
+, gnused
 , buildPackages
 }:
 
diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
index 4567e8b43e9f..8682b04f9a3e 100644
--- a/pkgs/development/compilers/gcc/6/default.nix
+++ b/pkgs/development/compilers/gcc/6/default.nix
@@ -16,30 +16,30 @@
   # we opt to always build everything unlike our usual policy.
   enableShared ? true
 , enableLTO ? true
-, texinfo ? null
+, texinfo
 , flex
-, perl ? null # optional, for texi2pod (then pod2man); required for Java
+, perl # optional, for texi2pod (then pod2man); required for Java
 , gmp, mpfr, libmpc, gettext, which, patchelf
 , libelf                      # optional, for link-time optimizations (LTO)
-, isl ? null # optional, for the Graphite optimization framework.
-, zlib ? null, boehmgc ? null
-, gnatboot ? null
-, zip ? null, unzip ? null, pkg-config ? null
-, gtk2 ? null, libart_lgpl ? null
-, libX11 ? null, libXt ? null, libSM ? null, libICE ? null, libXtst ? null
-, libXrender ? null, xorgproto ? null
-, libXrandr ? null, libXi ? null
+, isl # optional, for the Graphite optimization framework.
+, zlib, boehmgc
+, gnatboot
+, zip, unzip, pkg-config
+, gtk2, libart_lgpl ? null
+, libX11, libXt, libSM, libICE, libXtst
+, libXrender, xorgproto
+, libXrandr, libXi
 , x11Support ? langJava
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
-, libcCross ? null
-, threadsCross ? null # for MinGW
+, libcCross
+, threadsCross # for MinGW
 , crossStageStatic ? false
 , # Strip kills static libs of other archs (hence no cross)
   stripped ? stdenv.hostPlatform.system == stdenv.buildPlatform.system
           && stdenv.targetPlatform.system == stdenv.hostPlatform.system
-, gnused ? null
+, gnused
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
 }:
diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
index 44e8b38fdf80..fb040ef665b0 100644
--- a/pkgs/development/compilers/gcc/7/default.nix
+++ b/pkgs/development/compilers/gcc/7/default.nix
@@ -14,22 +14,22 @@
   # we opt to always build everything unlike our usual policy.
   enableShared ? true
 , enableLTO ? true
-, texinfo ? null
-, perl ? null # optional, for texi2pod (then pod2man)
+, texinfo
+, perl # optional, for texi2pod (then pod2man)
 , gmp, mpfr, libmpc, gettext, which, patchelf
 , libelf                      # optional, for link-time optimizations (LTO)
-, isl ? null # optional, for the Graphite optimization framework.
-, zlib ? null
+, isl # optional, for the Graphite optimization framework.
+, zlib
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
-, libcCross ? null
-, threadsCross ? null # for MinGW
+, libcCross
+, threadsCross # for MinGW
 , crossStageStatic ? false
 , # Strip kills static libs of other archs (hence no cross)
   stripped ? stdenv.hostPlatform.system == stdenv.buildPlatform.system
           && stdenv.targetPlatform.system == stdenv.hostPlatform.system
-, gnused ? null
+, gnused
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
 }:
diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index b264d37418e8..f4da8c22acad 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -14,22 +14,22 @@
   # we opt to always build everything unlike our usual policy.
   enableShared ? true
 , enableLTO ? true
-, texinfo ? null
-, perl ? null # optional, for texi2pod (then pod2man)
+, texinfo
+, perl # optional, for texi2pod (then pod2man)
 , gmp, mpfr, libmpc, gettext, which, patchelf
 , libelf                      # optional, for link-time optimizations (LTO)
-, isl ? null # optional, for the Graphite optimization framework.
-, zlib ? null
+, isl # optional, for the Graphite optimization framework.
+, zlib
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
-, libcCross ? null
-, threadsCross ? null # for MinGW
+, libcCross
+, threadsCross # for MinGW
 , crossStageStatic ? false
 , # Strip kills static libs of other archs (hence no cross)
   stripped ? stdenv.hostPlatform.system == stdenv.buildPlatform.system
           && stdenv.targetPlatform.system == stdenv.hostPlatform.system
-, gnused ? null
+, gnused
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
 }:
diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
index 857263e51e0b..0a9017f92061 100644
--- a/pkgs/development/compilers/gcc/9/default.nix
+++ b/pkgs/development/compilers/gcc/9/default.nix
@@ -16,23 +16,23 @@
   # we opt to always build everything unlike our usual policy.
   enableShared ? true
 , enableLTO ? true
-, texinfo ? null
-, perl ? null # optional, for texi2pod (then pod2man)
+, texinfo
+, perl # optional, for texi2pod (then pod2man)
 , gmp, mpfr, libmpc, gettext, which, patchelf
 , libelf                      # optional, for link-time optimizations (LTO)
-, isl ? null # optional, for the Graphite optimization framework.
-, zlib ? null
-, gnatboot ? null
+, isl # optional, for the Graphite optimization framework.
+, zlib
+, gnatboot
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
-, libcCross ? null
-, threadsCross ? null # for MinGW
+, libcCross
+, threadsCross # for MinGW
 , crossStageStatic ? false
 , # Strip kills static libs of other archs (hence no cross)
   stripped ? stdenv.hostPlatform.system == stdenv.buildPlatform.system
           && stdenv.targetPlatform.system == stdenv.hostPlatform.system
-, gnused ? null
+, gnused
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
 }:
diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
index 3d2fd7551e67..6204fc357006 100644
--- a/pkgs/development/compilers/gerbil/build.nix
+++ b/pkgs/development/compilers/gerbil/build.nix
@@ -2,7 +2,7 @@
   openssl, zlib, sqlite, libxml2, libyaml, libmysqlclient, lmdb, leveldb, postgresql,
   version, git-version,
   gambit-support,
-  gambit ? pkgs.gambit, gambit-params ? pkgs.gambit-support.stable-params, src }:
+  gambit, gambit-params ? pkgs.gambit-support.stable-params, src }:
 
 # We use Gambit, that works 10x better with GCC than Clang. See ../gambit/build.nix
 let stdenv = gccStdenv; in
diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
index 10ca2f6662c2..936331687b14 100644
--- a/pkgs/development/compilers/ghc/8.10.4.nix
+++ b/pkgs/development/compilers/ghc/8.10.4.nix
@@ -5,10 +5,10 @@
 , autoconf, automake, coreutils, fetchpatch, fetchurl, perl, python3, m4, sphinx
 , bash
 
-, libiconv ? null, ncurses
+, libiconv, ncurses
 
 , # GHC can be built with system libffi or a bundled one.
-  libffi ? null
+  libffi
 
 , useLLVM ? !stdenv.targetPlatform.isx86
 , # LLVM is conceptually a run-time-only depedendency, but for
diff --git a/pkgs/development/compilers/ghc/8.8.4.nix b/pkgs/development/compilers/ghc/8.8.4.nix
index 238266147167..0569a5b66b38 100644
--- a/pkgs/development/compilers/ghc/8.8.4.nix
+++ b/pkgs/development/compilers/ghc/8.8.4.nix
@@ -5,10 +5,10 @@
 , autoconf, automake, coreutils, fetchurl, perl, python3, m4, sphinx
 , bash
 
-, libiconv ? null, ncurses
+, libiconv, ncurses
 
 , # GHC can be built with system libffi or a bundled one.
-  libffi ? null
+  libffi
 
 , useLLVM ? !stdenv.targetPlatform.isx86
 , # LLVM is conceptually a run-time-only depedendency, but for
diff --git a/pkgs/development/compilers/ghc/9.0.1.nix b/pkgs/development/compilers/ghc/9.0.1.nix
index d2ae51c66dee..5ac1ba9477da 100644
--- a/pkgs/development/compilers/ghc/9.0.1.nix
+++ b/pkgs/development/compilers/ghc/9.0.1.nix
@@ -5,11 +5,11 @@
 , autoconf, automake, coreutils, fetchurl, perl, python3, m4, sphinx
 , bash
 
-, libiconv ? null, ncurses
-, glibcLocales ? null
+, libiconv, ncurses
+, glibcLocales
 
 , # GHC can be built with system libffi or a bundled one.
-  libffi ? null
+  libffi
 
 , useLLVM ? !stdenv.targetPlatform.isx86
 , # LLVM is conceptually a run-time-only depedendency, but for
diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 2ea14b78cc4a..ec898f647281 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -5,10 +5,10 @@
 , autoconf, autoreconfHook, automake, coreutils, fetchgit, perl, python3, m4, sphinx
 , bash
 
-, libiconv ? null, ncurses
+, libiconv, ncurses
 
 , # GHC can be built with system libffi or a bundled one.
-  libffi ? null
+  libffi
 
   # Libdw.c only supports x86_64, i686 and s390x
 , enableDwarf ? stdenv.targetPlatform.isx86 &&
diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
index efb299854525..e60fddd00066 100644
--- a/pkgs/development/compilers/nextpnr/default.nix
+++ b/pkgs/development/compilers/nextpnr/default.nix
@@ -4,9 +4,9 @@
 , llvmPackages
 
 , enableGui ? false
-, wrapQtAppsHook ? null
-, qtbase ? null
-, OpenGL ? null
+, wrapQtAppsHook
+, qtbase
+, OpenGL
 }:
 
 let
diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
index 713b32a349b4..011b039ca717 100644
--- a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
@@ -11,7 +11,7 @@
 , makeWrapper
 , unzip
 , file
-, xorg ? null
+, xorg
 , installjdk ? true
 , pluginSupport ? true
 , installjce ? false
diff --git a/pkgs/development/compilers/orc/default.nix b/pkgs/development/compilers/orc/default.nix
index 40c89d0cc59b..5d4e947ccb07 100644
--- a/pkgs/development/compilers/orc/default.nix
+++ b/pkgs/development/compilers/orc/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, meson, ninja
-, gtk-doc ? null, file, docbook_xsl
+, gtk-doc, file, docbook_xsl
 , buildDevDoc ? gtk-doc != null
 }: let
   inherit (lib) optional optionals;
diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
index eea60786f4af..11b0550d8ae9 100644
--- a/pkgs/development/compilers/solc/default.nix
+++ b/pkgs/development/compilers/solc/default.nix
@@ -6,11 +6,11 @@
 , ncurses
 , python3
 , z3Support ? true
-, z3 ? null
+, z3
 , cvc4Support ? gccStdenv.isLinux
-, cvc4 ? null
-, cln ? null
-, gmp ? null
+, cvc4
+, cln
+, gmp
 }:
 
 # compiling source/libsmtutil/CVC4Interface.cpp breaks on clang on Darwin,
diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
index 326fb9eff7d0..2e71d8a34086 100644
--- a/pkgs/development/compilers/vlang/default.nix
+++ b/pkgs/development/compilers/vlang/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, glfw, freetype, openssl, upx ? null }:
+{ lib, stdenv, fetchFromGitHub, glfw, freetype, openssl, upx }:
 
 assert stdenv.hostPlatform.isUnix -> upx != null;
 
diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
index cdb904523651..7d676a5346ed 100644
--- a/pkgs/development/coq-modules/interval/default.nix
+++ b/pkgs/development/coq-modules/interval/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, which, autoconf, coq, coquelicot, flocq, bignums ? null, version ? null }:
+{ lib, mkCoqDerivation, which, autoconf, coq, coquelicot, flocq, bignums, version ? null }:
 
 with lib; mkCoqDerivation {
   pname = "interval";
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 8392e751da2d..2344549a8798 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -2,7 +2,7 @@
 , buildHaskellPackages
 , compilerConfig ? (self: super: {})
 , packageSetConfig ? (self: super: {})
-, overrides ? (self: super: {})
+, overrides
 , initialPackages ? import ./initial-packages.nix
 , nonHackagePackages ? import ./non-hackage-packages.nix
 , configurationCommon ? import ./configuration-common.nix
diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index e8228d23b0c9..13b2ea4f599f 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -27,25 +27,25 @@
 , curl
 , blas, lapack
 # These two should use the same lapack and blas as the above
-, qrupdate, arpack, suitesparse ? null
+, qrupdate, arpack, suitesparse
 # If set to true, the above 5 deps are overriden to use the blas and lapack
 # with 64 bit indexes support. If all are not compatible, the build will fail.
 , use64BitIdx ? false
 , libwebp
 , gl2ps
-, ghostscript ? null
-, hdf5 ? null
-, glpk ? null
-, gnuplot ? null
+, ghostscript
+, hdf5
+, glpk
+, gnuplot
 # - Include support for GNU readline:
 , enableReadline ? true
-, readline ? null
+, readline
 # - Build Java interface:
 , enableJava ? true
-, jdk ? null
-, python ? null
+, jdk
+, python
 , overridePlatforms ? null
-, sundials ? null
+, sundials
 # - Packages required for building extra packages.
 , newScope
 , callPackage
@@ -53,14 +53,14 @@
 , makeWrapper
 # - Build Octave Qt GUI:
 , enableQt ? false
-, qtbase ? null
-, qtsvg ? null
-, qtscript ? null
-, qscintilla ? null
-, qttools ? null
+, qtbase
+, qtsvg
+, qtscript
+, qscintilla
+, qttools
 # - JIT compiler for loops:
 , enableJIT ? false
-, llvm ? null
+, llvm
 , libiconv
 , darwin
 }:
diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 5ee88ebb8810..6561f9ee59d7 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -8,7 +8,7 @@
 , openssl
 , readline
 , sqlite
-, tcl ? null, tk ? null, tix ? null, xlibsWrapper ? null, libX11 ? null, x11Support ? false
+, tcl, tk, tix, xlibsWrapper, libX11, x11Support ? false
 , zlib
 , self
 , configd, coreutils
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index f52255f4748b..9fd78e3b3d23 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -4,15 +4,15 @@
 , libffi
 , gdbm
 , xz
-, mime-types ? null, mimetypesSupport ? true
+, mime-types, mimetypesSupport ? true
 , ncurses
 , openssl
 , readline
 , sqlite
-, tcl ? null, tk ? null, tix ? null, libX11 ? null, xorgproto ? null, x11Support ? false
-, bluez ? null, bluezSupport ? false
+, tcl, tk, tix, libX11, xorgproto, x11Support ? false
+, bluez, bluezSupport ? false
 , zlib
-, tzdata ? null
+, tzdata
 , self
 , configd
 , autoreconfHook
diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 668a4e24b39e..e84cb144460e 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, substituteAll, fetchurl
-, zlib ? null, zlibSupport ? true, bzip2, pkg-config, libffi, libunwind, Security
+, zlib, zlibSupport ? true, bzip2, pkg-config, libffi, libunwind, Security
 , sqlite, openssl, ncurses, python, expat, tcl, tk, tix, xlibsWrapper, libX11
 , self, gdbm, db, xz
 , python-setup-hook
diff --git a/pkgs/development/libraries/aravis/default.nix b/pkgs/development/libraries/aravis/default.nix
index 67e621ad8597..354824e39764 100644
--- a/pkgs/development/libraries/aravis/default.nix
+++ b/pkgs/development/libraries/aravis/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, gtk-doc, intltool
 , audit, glib, libusb1, libxml2
 , wrapGAppsHook
-, gstreamer ? null
-, gst-plugins-base ? null
-, gst-plugins-good ? null
-, gst-plugins-bad ? null
-, libnotify ? null
-, gnome ? null
-, gtk3 ? null
+, gstreamer
+, gst-plugins-base
+, gst-plugins-good
+, gst-plugins-bad
+, libnotify
+, gnome
+, gtk3
 , enableUsb ? true
 , enablePacketSocket ? true
 , enableViewer ? true
diff --git a/pkgs/development/libraries/audio/suil/default.nix b/pkgs/development/libraries/audio/suil/default.nix
index 1c978a18f8f9..2609ab9170e9 100644
--- a/pkgs/development/libraries/audio/suil/default.nix
+++ b/pkgs/development/libraries/audio/suil/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchurl, gtk2, lv2, pkg-config, python3, serd, sord, sratom
 , wafHook
-, withQt4 ? true, qt4 ? null
-, withQt5 ? false, qt5 ? null }:
+, withQt4 ? true, qt4
+, withQt5 ? false, qt5 }:
 
 # I haven't found an XOR operator in nix...
 assert withQt4 || withQt5;
diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
index a52d1be566e6..ebbdbb2f84c8 100644
--- a/pkgs/development/libraries/avahi/default.nix
+++ b/pkgs/development/libraries/avahi/default.nix
@@ -1,13 +1,13 @@
 { fetchurl, fetchpatch, lib, stdenv, pkg-config, libdaemon, dbus, perlPackages
 , expat, gettext, intltool, glib, libiconv, writeShellScriptBin, libevent
 , nixosTests
-, gtk3Support ? false, gtk3 ? null
-, qt4 ? null
+, gtk3Support ? false, gtk3
+, qt4
 , qt4Support ? false
-, qt5 ? null
+, qt5
 , qt5Support ? false
 , withLibdnssdCompat ? false
-, python ? null
+, python
 , withPython ? false }:
 
 assert qt4Support -> qt4 != null;
diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index f18a7e94f069..504dd302a05f 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -5,7 +5,7 @@
 , xcbSupport ? x11Support, libxcb, xcbutil # no longer experimental since 1.12
 , libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
 , glSupport ? x11Support && config.cairo.gl or (libGLSupported && stdenv.isLinux)
-, libGL ? null # libGLU libGL is no longer a big dependency
+, libGL # libGLU libGL is no longer a big dependency
 , pdfSupport ? true
 , darwin
 }:
diff --git a/pkgs/development/libraries/celt/generic.nix b/pkgs/development/libraries/celt/generic.nix
index d4fe5e83658b..1d3d714711af 100644
--- a/pkgs/development/libraries/celt/generic.nix
+++ b/pkgs/development/libraries/celt/generic.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, version, src
-, liboggSupport ? true, libogg ? null # if disabled only the library will be built
+, liboggSupport ? true, libogg # if disabled only the library will be built
 , prePatch ? ""
 , ...
 }:
diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index 1d1df0d24fc7..6f8a51e8e612 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -7,9 +7,9 @@
 , systemd
 , audit
 , libapparmor
-, libX11 ? null
-, libICE ? null
-, libSM ? null
+, libX11
+, libICE
+, libSM
 , x11Support ? (stdenv.isLinux || stdenv.isDarwin)
 , dbus
 , docbook_xml_dtd_44
diff --git a/pkgs/development/libraries/faac/default.nix b/pkgs/development/libraries/faac/default.nix
index dbc56572d537..8f7b93299ec3 100644
--- a/pkgs/development/libraries/faac/default.nix
+++ b/pkgs/development/libraries/faac/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, autoreconfHook
-, mp4v2Support ? true, mp4v2 ? null
+, mp4v2Support ? true, mp4v2
 , drmSupport ? false # Digital Radio Mondiale
 }:
 
diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
index 432fcdff9377..325d154f7cc8 100644
--- a/pkgs/development/libraries/ffmpeg-full/default.nix
+++ b/pkgs/development/libraries/ffmpeg-full/default.nix
@@ -47,95 +47,95 @@
 /*
  *  External libraries options
  */
-, alsa-lib ? null # Alsa in/output support
-#, avisynth ? null # Support for reading AviSynth scripts
-, bzip2 ? null
-, celt ? null # CELT decoder
-#, crystalhd ? null # Broadcom CrystalHD hardware acceleration
-, dav1d ? null # AV1 decoder (focused on speed and correctness)
-#, decklinkExtlib ? false, blackmagic-design-desktop-video ? null # Blackmagic Design DeckLink I/O support
-, fdkaacExtlib ? false, fdk_aac ? null # Fraunhofer FDK AAC de/encoder
-#, flite ? null # Flite (voice synthesis) support
-, fontconfig ? null # Needed for drawtext filter
-, freetype ? null # Needed for drawtext filter
-, frei0r ? null # frei0r video filtering
-, fribidi ? null # Needed for drawtext filter
-, game-music-emu ? null # Game Music Emulator
-, gnutls ? null
-, gsm ? null # GSM de/encoder
-#, ilbc ? null # iLBC de/encoder
-, libjack2 ? null # Jack audio (only version 2 is supported in this build)
-, ladspaH ? null # LADSPA audio filtering
-, lame ? null # LAME MP3 encoder
-, libass ? null # (Advanced) SubStation Alpha subtitle rendering
-, libaom ? null # AV1 encoder
-, libbluray ? null # BluRay reading
-, libbs2b ? null # bs2b DSP library
-, libcaca ? null # Textual display (ASCII art)
-#, libcdio-paranoia ? null # Audio CD grabbing
-, libdc1394 ? null, libraw1394 ? null # IIDC-1394 grabbing (ieee 1394)
-, libdrm ? null # libdrm support
-, libiconv ? null
-#, libiec61883 ? null, libavc1394 ? null # iec61883 (also uses libraw1394)
-, libmfx ? null # Hardware acceleration vis libmfx
-, libmodplug ? null # ModPlug support
-, libmysofa ? null # HRTF support via SOFAlizer
-#, libnut ? null # NUT (de)muxer, native (de)muser exists
-, libogg ? null # Ogg container used by vorbis & theora
-, libopus ? null # Opus de/encoder
-, librsvg ? null # SVG protocol
-, libssh ? null # SFTP protocol
-, libtheora ? null # Theora encoder
-, libv4l ? null # Video 4 Linux support
-, libva ? null # Vaapi hardware acceleration
-, libvdpau ? null # Vdpau hardware acceleration
-, libvmaf ? null # Netflix's VMAF (Video Multi-Method Assessment Fusion)
-, libvorbis ? null # Vorbis de/encoding, native encoder exists
-, libvpx ? null # VP8 & VP9 de/encoding
-, libwebp ? null # WebP encoder
-, libX11 ? null # Xlib support
-, libxcb ? null # X11 grabbing using XCB
+, alsa-lib # Alsa in/output support
+#, avisynth # Support for reading AviSynth scripts
+, bzip2
+, celt # CELT decoder
+#, crystalhd # Broadcom CrystalHD hardware acceleration
+, dav1d # AV1 decoder (focused on speed and correctness)
+#, decklinkExtlib ? false, blackmagic-design-desktop-video # Blackmagic Design DeckLink I/O support
+, fdkaacExtlib ? false, fdk_aac # Fraunhofer FDK AAC de/encoder
+#, flite # Flite (voice synthesis) support
+, fontconfig # Needed for drawtext filter
+, freetype # Needed for drawtext filter
+, frei0r # frei0r video filtering
+, fribidi # Needed for drawtext filter
+, game-music-emu # Game Music Emulator
+, gnutls
+, gsm # GSM de/encoder
+#, ilbc # iLBC de/encoder
+, libjack2 # Jack audio (only version 2 is supported in this build)
+, ladspaH # LADSPA audio filtering
+, lame # LAME MP3 encoder
+, libass # (Advanced) SubStation Alpha subtitle rendering
+, libaom # AV1 encoder
+, libbluray # BluRay reading
+, libbs2b # bs2b DSP library
+, libcaca # Textual display (ASCII art)
+#, libcdio-paranoia # Audio CD grabbing
+, libdc1394, libraw1394 # IIDC-1394 grabbing (ieee 1394)
+, libdrm # libdrm support
+, libiconv
+#, libiec61883, libavc1394 # iec61883 (also uses libraw1394)
+, libmfx # Hardware acceleration vis libmfx
+, libmodplug # ModPlug support
+, libmysofa # HRTF support via SOFAlizer
+#, libnut # NUT (de)muxer, native (de)muser exists
+, libogg # Ogg container used by vorbis & theora
+, libopus # Opus de/encoder
+, librsvg # SVG protocol
+, libssh # SFTP protocol
+, libtheora # Theora encoder
+, libv4l # Video 4 Linux support
+, libva # Vaapi hardware acceleration
+, libvdpau # Vdpau hardware acceleration
+, libvmaf # Netflix's VMAF (Video Multi-Method Assessment Fusion)
+, libvorbis # Vorbis de/encoding, native encoder exists
+, libvpx # VP8 & VP9 de/encoding
+, libwebp # WebP encoder
+, libX11 # Xlib support
+, libxcb # X11 grabbing using XCB
 , libxcbshmExtlib ? true # X11 grabbing shm communication
 , libxcbxfixesExtlib ? true # X11 grabbing mouse rendering
 , libxcbshapeExtlib ? true # X11 grabbing shape rendering
-, libXv ? null # Xlib support
-, libXext ? null # Xlib support
-, xz ? null # xz-utils
-, nvenc ? !stdenv.isDarwin && !stdenv.isAarch64, nv-codec-headers ? null # NVIDIA NVENC support
-, openal ? null # OpenAL 1.1 capture support
-#, opencl ? null # OpenCL code
-, opencore-amr ? null # AMR-NB de/encoder & AMR-WB decoder
-#, opencv ? null # Video filtering
-, openglExtlib ? false, libGL ? null, libGLU ? null # OpenGL rendering
-#, openh264 ? null # H.264/AVC encoder
-, openjpeg ? null # JPEG 2000 de/encoder
-, opensslExtlib ? false, openssl ? null
-, libpulseaudio ? null # Pulseaudio input support
-, rav1e ? null # AV1 encoder (focused on speed and safety)
-, svt-av1 ? null # AV1 encoder/decoder (focused on speed and correctness)
-, rtmpdump ? null # RTMP[E] support
-#, libquvi ? null # Quvi input support
-, samba ? null # Samba protocol
-#, schroedinger ? null # Dirac de/encoder
-, SDL2 ? null
-#, shine ? null # Fixed-point MP3 encoder
-, soxr ? null # Resampling via soxr
-, speex ? null # Speex de/encoder
-, srt ? null # Secure Reliable Transport (SRT) protocol
-#, twolame ? null # MP2 encoder
-#, utvideo ? null # Ut Video de/encoder
-, vid-stab ? null # Video stabilization
-#, vo-aacenc ? null # AAC encoder
-, vo-amrwbenc ? null # AMR-WB encoder
-, x264 ? null # H.264/AVC encoder
-, x265 ? null # H.265/HEVC encoder
-, xavs ? null # AVS encoder
-, xvidcore ? null # Xvid encoder, native encoder exists
-, zeromq4 ? null # Message passing
-, zlib ? null
-, vulkan-loader ? null
-, glslang ? null
-#, zvbi ? null # Teletext support
+, libXv # Xlib support
+, libXext # Xlib support
+, xz # xz-utils
+, nvenc ? !stdenv.isDarwin && !stdenv.isAarch64, nv-codec-headers # NVIDIA NVENC support
+, openal # OpenAL 1.1 capture support
+#, opencl # OpenCL code
+, opencore-amr # AMR-NB de/encoder & AMR-WB decoder
+#, opencv # Video filtering
+, openglExtlib ? false, libGL, libGLU # OpenGL rendering
+#, openh264 # H.264/AVC encoder
+, openjpeg # JPEG 2000 de/encoder
+, opensslExtlib ? false, openssl
+, libpulseaudio # Pulseaudio input support
+, rav1e # AV1 encoder (focused on speed and safety)
+, svt-av1 # AV1 encoder/decoder (focused on speed and correctness)
+, rtmpdump # RTMP[E] support
+#, libquvi # Quvi input support
+, samba # Samba protocol
+#, schroedinger # Dirac de/encoder
+, SDL2
+#, shine # Fixed-point MP3 encoder
+, soxr # Resampling via soxr
+, speex # Speex de/encoder
+, srt # Secure Reliable Transport (SRT) protocol
+#, twolame # MP2 encoder
+#, utvideo # Ut Video de/encoder
+, vid-stab # Video stabilization
+#, vo-aacenc # AAC encoder
+, vo-amrwbenc # AMR-WB encoder
+, x264 # H.264/AVC encoder
+, x265 # H.265/HEVC encoder
+, xavs # AVS encoder
+, xvidcore # Xvid encoder, native encoder exists
+, zeromq4 # Message passing
+, zlib
+, vulkan-loader
+, glslang
+#, zvbi # Teletext support
 /*
  *  Developer options
  */
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index d52abd4ab09f..f49273220c17 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -2,14 +2,14 @@
 , alsa-lib, bzip2, fontconfig, freetype, gnutls, libiconv, lame, libass, libogg
 , libssh, libtheora, libva, libdrm, libvorbis, libvpx, xz, libpulseaudio, soxr
 , x264, x265, xvidcore, zlib, libopus, speex, nv-codec-headers, dav1d
-, openglSupport ? false, libGLU ? null, libGL ? null
-, libmfxSupport ? false, intel-media-sdk ? null
-, libaomSupport ? false, libaom ? null
+, openglSupport ? false, libGLU, libGL
+, libmfxSupport ? false, intel-media-sdk
+, libaomSupport ? false, libaom
 # Build options
 , runtimeCpuDetectBuild ? true # Detect CPU capabilities at runtime
 , multithreadBuild ? true # Multithreading via pthreads/win32 threads
-, sdlSupport ? !stdenv.isAarch32, SDL ? null, SDL2 ? null
-, vdpauSupport ? !stdenv.isAarch32, libvdpau ? null
+, sdlSupport ? !stdenv.isAarch32, SDL, SDL2
+, vdpauSupport ? !stdenv.isAarch32, libvdpau
 # Developer options
 , debugDeveloper ? false
 , optimizationsDeveloper ? true
diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
index 9385903b3f59..6b244c341741 100644
--- a/pkgs/development/libraries/fftw/default.nix
+++ b/pkgs/development/libraries/fftw/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, lib, llvmPackages ? null, precision ? "double", perl }:
+{ fetchurl, stdenv, lib, llvmPackages, precision ? "double", perl }:
 
 with lib;
 
diff --git a/pkgs/development/libraries/flint/default.nix b/pkgs/development/libraries/flint/default.nix
index 548f561f25a0..28938518c107 100644
--- a/pkgs/development/libraries/flint/default.nix
+++ b/pkgs/development/libraries/flint/default.nix
@@ -5,7 +5,7 @@
 , mpir
 , mpfr
 , ntl
-, openblas ? null, blas, lapack
+, openblas, blas, lapack
 , withBlas ? true
 }:
 
diff --git a/pkgs/development/libraries/freetds/default.nix b/pkgs/development/libraries/freetds/default.nix
index 56f0e03921be..769b2ffaa460 100644
--- a/pkgs/development/libraries/freetds/default.nix
+++ b/pkgs/development/libraries/freetds/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, autoreconfHook, pkg-config
 , openssl
-, odbcSupport ? true, unixODBC ? null }:
+, odbcSupport ? true, unixODBC }:
 
 assert odbcSupport -> unixODBC != null;
 
diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index 36a930956033..c33f84db07c0 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -4,10 +4,10 @@
 , pkg-config
 , zlib
 , libpng
-, libjpeg ? null
-, libwebp ? null
-, libtiff ? null
-, libXpm ? null
+, libjpeg
+, libwebp
+, libtiff
+, libXpm
 , fontconfig
 , freetype
 }:
diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 3c8fe4d569fa..49444335b835 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -1,7 +1,7 @@
 { config, lib, stdenv, fetchurl, gettext, meson, ninja, pkg-config, perl, python3
 , libiconv, zlib, libffi, pcre, libelf, gnome, libselinux, bash, gnum4, gtk-doc, docbook_xsl, docbook_xml_dtd_45
 # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
-, util-linuxMinimal ? null
+, util-linuxMinimal
 , buildPackages
 
 # this is just for tests (not in the closure of any regular package)
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index e651a8effac9..73d005dcf7b4 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -25,8 +25,8 @@
 { stdenv, lib
 , buildPackages
 , fetchurl
-, linuxHeaders ? null
-, gd ? null, libpng ? null
+, linuxHeaders
+, gd, libpng
 , libidn2
 , bison
 , python3Minimal
diff --git a/pkgs/development/libraries/gloox/default.nix b/pkgs/development/libraries/gloox/default.nix
index 82429add2619..737d9cd0d042 100644
--- a/pkgs/development/libraries/gloox/default.nix
+++ b/pkgs/development/libraries/gloox/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl
-, zlibSupport ? true, zlib ? null
-, sslSupport ? true, openssl ? null
-, idnSupport ? true, libidn ? null
+, zlibSupport ? true, zlib
+, sslSupport ? true, openssl
+, idnSupport ? true, libidn
 }:
 
 assert zlibSupport -> zlib != null;
diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
index c8dad069dccc..2583395661e3 100644
--- a/pkgs/development/libraries/gpgme/default.nix
+++ b/pkgs/development/libraries/gpgme/default.nix
@@ -3,8 +3,8 @@
 , file, which, ncurses
 , texinfo
 , buildPackages
-, qtbase ? null
-, pythonSupport ? false, swig2 ? null, python ? null
+, qtbase
+, pythonSupport ? false, swig2, python
 }:
 
 let
diff --git a/pkgs/development/libraries/gss/default.nix b/pkgs/development/libraries/gss/default.nix
index ec4e54c339b0..68c0143d6bd0 100644
--- a/pkgs/development/libraries/gss/default.nix
+++ b/pkgs/development/libraries/gss/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl
-, withShishi ? !stdenv.isDarwin, shishi ? null
+, withShishi ? !stdenv.isDarwin, shishi
 }:
 
 assert withShishi -> shishi != null;
diff --git a/pkgs/development/libraries/highfive/default.nix b/pkgs/development/libraries/highfive/default.nix
index 015147d70bc3..21ad5681f5c9 100644
--- a/pkgs/development/libraries/highfive/default.nix
+++ b/pkgs/development/libraries/highfive/default.nix
@@ -5,8 +5,10 @@
 , eigen
 , hdf5
 , mpiSupport ? hdf5.mpiSupport
-, mpi ? hdf5.mpi
 }:
+let
+  mpi = hdf5.mpi;
+in
 
 assert mpiSupport -> mpi != null;
 
diff --git a/pkgs/development/libraries/imlib2/default.nix b/pkgs/development/libraries/imlib2/default.nix
index 23550bbc8072..e1fd7ffc9b0e 100644
--- a/pkgs/development/libraries/imlib2/default.nix
+++ b/pkgs/development/libraries/imlib2/default.nix
@@ -4,7 +4,7 @@
 # imlib2 can load images from ID3 tags.
 , libid3tag
 , freetype , bzip2, pkg-config
-, x11Support ? true, xlibsWrapper ? null
+, x11Support ? true, xlibsWrapper
 }:
 
 let
diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
index 222747b4d734..ec610e2b111e 100644
--- a/pkgs/development/libraries/kmsxx/default.nix
+++ b/pkgs/development/libraries/kmsxx/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config, libdrm
-, withPython ? false, python ? null }:
+, withPython ? false, python }:
 
 stdenv.mkDerivation {
   pname = "kmsxx";
diff --git a/pkgs/development/libraries/lame/default.nix b/pkgs/development/libraries/lame/default.nix
index 8ed0962bece8..4a8914ff4114 100644
--- a/pkgs/development/libraries/lame/default.nix
+++ b/pkgs/development/libraries/lame/default.nix
@@ -1,12 +1,12 @@
 { lib, stdenv, fetchurl
-, nasmSupport ? true, nasm ? null # Assembly optimizations
+, nasmSupport ? true, nasm # Assembly optimizations
 , cpmlSupport ? true # Compaq's fast math library
-#, efenceSupport ? false, libefence ? null # Use ElectricFence for malloc debugging
-, sndfileFileIOSupport ? false, libsndfile ? null # Use libsndfile, instead of lame's internal routines
+#, efenceSupport ? false, libefence # Use ElectricFence for malloc debugging
+, sndfileFileIOSupport ? false, libsndfile # Use libsndfile, instead of lame's internal routines
 , analyzerHooksSupport ? true # Use analyzer hooks
 , decoderSupport ? true # mpg123 decoder
 , frontendSupport ? true # Build the lame executable
-#, mp3xSupport ? false, gtk1 ? null # Build GTK frame analyzer
+#, mp3xSupport ? false, gtk1 # Build GTK frame analyzer
 , mp3rtpSupport ? false # Build mp3rtp
 , debugSupport ? false # Debugging (disables optimizations)
 }:
diff --git a/pkgs/development/libraries/libappindicator/default.nix b/pkgs/development/libraries/libappindicator/default.nix
index 469235e2e6af..d7c971c75aa0 100644
--- a/pkgs/development/libraries/libappindicator/default.nix
+++ b/pkgs/development/libraries/libappindicator/default.nix
@@ -3,10 +3,10 @@
 { stdenv, fetchgit, lib
 , pkg-config, autoreconfHook
 , glib, dbus-glib, gtkVersion ? "3"
-, gtk2 ? null, libindicator-gtk2 ? null, libdbusmenu-gtk2 ? null
-, gtk3 ? null, libindicator-gtk3 ? null, libdbusmenu-gtk3 ? null
+, gtk2, libindicator-gtk2, libdbusmenu-gtk2
+, gtk3, libindicator-gtk3, libdbusmenu-gtk3
 , gtk-doc, vala, gobject-introspection
-, monoSupport ? false, mono ? null, gtk-sharp-2_0 ? null
+, monoSupport ? false, mono, gtk-sharp-2_0
  }:
 
 with lib;
diff --git a/pkgs/development/libraries/libass/default.nix b/pkgs/development/libraries/libass/default.nix
index afc99220534f..7264064f729b 100644
--- a/pkgs/development/libraries/libass/default.nix
+++ b/pkgs/development/libraries/libass/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, pkg-config, yasm
 , freetype, fribidi, harfbuzz
-, fontconfigSupport ? true, fontconfig ? null # fontconfig support
+, fontconfigSupport ? true, fontconfig # fontconfig support
 , rasterizerSupport ? false # Internal rasterizer
 , largeTilesSupport ? false # Use larger tiles in the rasterizer
 , libiconv
diff --git a/pkgs/development/libraries/libbluray/default.nix b/pkgs/development/libraries/libbluray/default.nix
index 3f90bb878adc..d19acc967ecd 100644
--- a/pkgs/development/libraries/libbluray/default.nix
+++ b/pkgs/development/libraries/libbluray/default.nix
@@ -1,9 +1,9 @@
 { lib, stdenv, fetchurl, pkg-config, fontconfig, autoreconfHook, DiskArbitration
-, withJava ? false, jdk ? null, ant ? null
-, withAACS ? false, libaacs ? null
-, withBDplus ? false, libbdplus ? null
-, withMetadata ? true, libxml2 ? null
-, withFonts ? true, freetype ? null
+, withJava ? false, jdk, ant
+, withAACS ? false, libaacs
+, withBDplus ? false, libbdplus
+, withMetadata ? true, libxml2
+, withFonts ? true, freetype
 }:
 
 with lib;
diff --git a/pkgs/development/libraries/libdbi-drivers/default.nix b/pkgs/development/libraries/libdbi-drivers/default.nix
index 6a86d4941bff..61c3b1fac206 100644
--- a/pkgs/development/libraries/libdbi-drivers/default.nix
+++ b/pkgs/development/libraries/libdbi-drivers/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, libdbi
-, libmysqlclient ? null
-, sqlite ? null
-, postgresql ? null
+, libmysqlclient
+, sqlite
+, postgresql
 }:
 
 with lib;
diff --git a/pkgs/development/libraries/libdbusmenu/default.nix b/pkgs/development/libraries/libdbusmenu/default.nix
index 8e9fe4de88ae..5e98364894b6 100644
--- a/pkgs/development/libraries/libdbusmenu/default.nix
+++ b/pkgs/development/libraries/libdbusmenu/default.nix
@@ -2,7 +2,7 @@
 , pkg-config, intltool
 , glib, dbus-glib, json-glib
 , gobject-introspection, vala
-, gtkVersion ? null, gtk2 ? null, gtk3 ? null }:
+, gtkVersion ? null, gtk2, gtk3 }:
 
 with lib;
 
diff --git a/pkgs/development/libraries/libextractor/default.nix b/pkgs/development/libraries/libextractor/default.nix
index cef1fbc512ae..53746dfcc707 100644
--- a/pkgs/development/libraries/libextractor/default.nix
+++ b/pkgs/development/libraries/libextractor/default.nix
@@ -1,7 +1,7 @@
 { fetchurl, lib, stdenv, substituteAll
 , libtool, gettext, zlib, bzip2, flac, libvorbis
 , exiv2, libgsf, rpm, pkg-config
-, gstreamerSupport ? true, gst_all_1 ? null
+, gstreamerSupport ? true, gst_all_1
 # ^ Needed e.g. for proper id3 and FLAC support.
 #   Set to `false` to decrease package closure size by about 87 MB (53%).
 , gstPlugins ? (gst: [ gst.gst-plugins-base gst.gst-plugins-good ])
@@ -12,8 +12,8 @@
 #   wrapProgram $out/bin/extract --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
 # '';
 # See also <https://nixos.org/nixpkgs/manual/#sec-language-gnome>.
-, gtkSupport ? true, glib ? null, gtk3 ? null
-, videoSupport ? true, ffmpeg ? null, libmpeg2 ? null}:
+, gtkSupport ? true, glib, gtk3
+, videoSupport ? true, ffmpeg, libmpeg2}:
 
 assert gstreamerSupport -> gst_all_1 != null && builtins.isList (gstPlugins gst_all_1);
 assert gtkSupport -> glib != null && gtk3 != null;
diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
index b3f6e1a7cdd9..08424fe9f676 100644
--- a/pkgs/development/libraries/libgda/default.nix
+++ b/pkgs/development/libraries/libgda/default.nix
@@ -19,9 +19,9 @@
 , autoconf-archive
 , yelp-tools
 , mysqlSupport ? false
-, libmysqlclient ? null
+, libmysqlclient
 , postgresSupport ? false
-, postgresql ? null
+, postgresql
 }:
 
 assert mysqlSupport -> libmysqlclient != null;
diff --git a/pkgs/development/libraries/libindicator/default.nix b/pkgs/development/libraries/libindicator/default.nix
index 139672f6d805..8d3f44ad9e06 100644
--- a/pkgs/development/libraries/libindicator/default.nix
+++ b/pkgs/development/libraries/libindicator/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, lib, file
 , pkg-config
-, gtkVersion ? "3", gtk2 ? null, gtk3 ? null }:
+, gtkVersion ? "3", gtk2, gtk3 }:
 
 with lib;
 
diff --git a/pkgs/development/libraries/libinfinity/default.nix b/pkgs/development/libraries/libinfinity/default.nix
index e68d27cacff5..cba79476873d 100644
--- a/pkgs/development/libraries/libinfinity/default.nix
+++ b/pkgs/development/libraries/libinfinity/default.nix
@@ -2,7 +2,7 @@
 , avahiSupport ? false # build support for Avahi in libinfinity
 , lib, stdenv, fetchurl, pkg-config, glib, libxml2, gnutls, gsasl
 , gobject-introspection
-, gtk3 ? null, gtk-doc, docbook_xsl, docbook_xml_dtd_412, avahi ? null, libdaemon, libidn, gss
+, gtk3, gtk-doc, docbook_xsl, docbook_xml_dtd_412, avahi, libdaemon, libidn, gss
 , libintl }:
 
 assert avahiSupport -> avahi != null;
diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index 8f1511de3304..11cc80be00fb 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitLab, pkg-config, meson, ninja
 , libevdev, mtdev, udev, libwacom
-, documentationSupport ? false, doxygen ? null, graphviz ? null # Documentation
-, eventGUISupport ? false, cairo ? null, glib ? null, gtk3 ? null # GUI event viewer support
-, testsSupport ? false, check ? null, valgrind ? null, python3 ? null
+, documentationSupport ? false, doxygen, graphviz # Documentation
+, eventGUISupport ? false, cairo, glib, gtk3 # GUI event viewer support
+, testsSupport ? false, check, valgrind, python3
 }:
 
 assert documentationSupport -> doxygen != null && graphviz != null && python3 != null;
diff --git a/pkgs/development/libraries/liblogging/default.nix b/pkgs/development/libraries/liblogging/default.nix
index 4a28bf677412..fe0aea671306 100644
--- a/pkgs/development/libraries/liblogging/default.nix
+++ b/pkgs/development/libraries/liblogging/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config
-, systemd ? null
+, systemd
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/development/libraries/liboping/default.nix b/pkgs/development/libraries/liboping/default.nix
index 932133e01921..9f04021498a7 100644
--- a/pkgs/development/libraries/liboping/default.nix
+++ b/pkgs/development/libraries/liboping/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ncurses ? null, perl ? null, lib }:
+{ stdenv, fetchurl, ncurses, perl, lib }:
 
 stdenv.mkDerivation rec {
   pname = "liboping";
diff --git a/pkgs/development/libraries/libosinfo/default.nix b/pkgs/development/libraries/libosinfo/default.nix
index c3852f25741f..923ec9c6dd63 100644
--- a/pkgs/development/libraries/libosinfo/default.nix
+++ b/pkgs/development/libraries/libosinfo/default.nix
@@ -18,7 +18,7 @@
 , hwdata
 , osinfo-db
 , substituteAll
-, vala ? null
+, vala
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/development/libraries/libwebp/default.nix b/pkgs/development/libraries/libwebp/default.nix
index 4908dc4a9ce1..c498c1011e57 100644
--- a/pkgs/development/libraries/libwebp/default.nix
+++ b/pkgs/development/libraries/libwebp/default.nix
@@ -1,10 +1,10 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, libtool
 , threadingSupport ? true # multi-threading
-, openglSupport ? false, freeglut ? null, libGL ? null, libGLU ? null # OpenGL (required for vwebp)
-, pngSupport ? true, libpng ? null # PNG image format
-, jpegSupport ? true, libjpeg ? null # JPEG image format
-, tiffSupport ? true, libtiff ? null # TIFF image format
-, gifSupport ? true, giflib ? null # GIF image format
+, openglSupport ? false, freeglut, libGL, libGLU # OpenGL (required for vwebp)
+, pngSupport ? true, libpng # PNG image format
+, jpegSupport ? true, libjpeg # JPEG image format
+, tiffSupport ? true, libtiff # TIFF image format
+, gifSupport ? true, giflib # GIF image format
 #, wicSupport ? true # Windows Imaging Component
 , alignedSupport ? false # Force aligned memory operations
 , swap16bitcspSupport ? false # Byte swap for 16bit color spaces
diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
index 45d5e0a40eb0..4291041b6f34 100644
--- a/pkgs/development/libraries/mapnik/default.nix
+++ b/pkgs/development/libraries/mapnik/default.nix
@@ -3,7 +3,7 @@
 , libwebp, libxml2, proj, python, sqlite, zlib
 
 # supply a postgresql package to enable the PostGIS input plugin
-, postgresql ? null
+, postgresql
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/development/libraries/mygui/default.nix b/pkgs/development/libraries/mygui/default.nix
index 740c1fec8834..8ed078b37c55 100644
--- a/pkgs/development/libraries/mygui/default.nix
+++ b/pkgs/development/libraries/mygui/default.nix
@@ -1,5 +1,5 @@
 {  lib, stdenv, fetchFromGitHub, libX11, cmake, ois, freetype, libuuid,
-   boost, pkg-config, withOgre ? false, ogre ? null, libGL, libGLU ? null } :
+   boost, pkg-config, withOgre ? false, ogre, libGL, libGLU } :
 
 let
   renderSystem = if withOgre then "3" else "4";
diff --git a/pkgs/development/libraries/neon/0.29.nix b/pkgs/development/libraries/neon/0.29.nix
index e0437fb7cea1..8f391a47b32d 100644
--- a/pkgs/development/libraries/neon/0.29.nix
+++ b/pkgs/development/libraries/neon/0.29.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, libxml2, pkg-config, perl
-, compressionSupport ? true, zlib ? null
-, sslSupport ? true, openssl ? null
+, compressionSupport ? true, zlib
+, sslSupport ? true, openssl
 , static ? false
 , shared ? true
 }:
diff --git a/pkgs/development/libraries/neon/default.nix b/pkgs/development/libraries/neon/default.nix
index 739c5e07d206..df13a47375b3 100644
--- a/pkgs/development/libraries/neon/default.nix
+++ b/pkgs/development/libraries/neon/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, libxml2, pkg-config
-, compressionSupport ? true, zlib ? null
-, sslSupport ? true, openssl ? null
+, compressionSupport ? true, zlib
+, sslSupport ? true, openssl
 , static ? stdenv.hostPlatform.isStatic
 , shared ? !stdenv.hostPlatform.isStatic
 }:
diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
index 676919f4cd8f..600fbfadbafe 100644
--- a/pkgs/development/libraries/nghttp2/default.nix
+++ b/pkgs/development/libraries/nghttp2/default.nix
@@ -1,15 +1,15 @@
 { lib, stdenv, fetchurl, pkg-config
 
 # Optional Dependencies
-, openssl ? null, zlib ? null
-, enableLibEv ? !stdenv.hostPlatform.isWindows, libev ? null
-, enableCAres ? !stdenv.hostPlatform.isWindows, c-ares ? null
-, enableHpack ? false, jansson ? null
-, enableAsioLib ? false, boost ? null
-, enableGetAssets ? false, libxml2 ? null
-, enableJemalloc ? false, jemalloc ? null
+, openssl, zlib
+, enableLibEv ? !stdenv.hostPlatform.isWindows, libev
+, enableCAres ? !stdenv.hostPlatform.isWindows, c-ares
+, enableHpack ? false, jansson
+, enableAsioLib ? false, boost
+, enableGetAssets ? false, libxml2
+, enableJemalloc ? false, jemalloc
 , enableApp ? with stdenv.hostPlatform; !isWindows && !isStatic
-, enablePython ? false, pythonPackages, ncurses ? null
+, enablePython ? false, pythonPackages, ncurses
 }:
 
 let inherit (pythonPackages) python cython setuptools; in
diff --git a/pkgs/development/libraries/ntl/default.nix b/pkgs/development/libraries/ntl/default.nix
index 6e41639d48e5..df25c6e877eb 100644
--- a/pkgs/development/libraries/ntl/default.nix
+++ b/pkgs/development/libraries/ntl/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , perl
 , gmp
-, gf2x ? null
+, gf2x
 # I asked the ntl maintainer weather or not to include gf2x by default:
 # > If I remember correctly, gf2x is now thread safe, so there's no reason not to use it.
 , withGf2x ? true
diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
index 2d469a406dec..776cce20c243 100644
--- a/pkgs/development/libraries/openal-soft/default.nix
+++ b/pkgs/development/libraries/openal-soft/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake
-, alsaSupport ? !stdenv.isDarwin, alsa-lib ? null
-, pulseSupport ? !stdenv.isDarwin, libpulseaudio ? null
+, alsaSupport ? !stdenv.isDarwin, alsa-lib
+, pulseSupport ? !stdenv.isDarwin, libpulseaudio
 , CoreServices, AudioUnit, AudioToolbox
 }:
 
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 3fed43d2d041..3ee2248a2ed5 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -27,15 +27,15 @@
 , callPackage
 , nixosTests
 , withMediaSession ? true
-, gstreamerSupport ? true, gst_all_1 ? null
-, ffmpegSupport ? true, ffmpeg ? null
-, bluezSupport ? true, bluez ? null, sbc ? null, libopenaptx ? null, ldacbt ? null, fdk_aac ? null
+, gstreamerSupport ? true, gst_all_1
+, ffmpegSupport ? true, ffmpeg
+, bluezSupport ? true, bluez, sbc, libopenaptx, ldacbt, fdk_aac
 , nativeHspSupport ? true
 , nativeHfpSupport ? true
 , ofonoSupport ? true
 , hsphfpdSupport ? true
-, pulseTunnelSupport ? true, libpulseaudio ? null
-, zeroconfSupport ? true, avahi ? null
+, pulseTunnelSupport ? true, libpulseaudio
+, zeroconfSupport ? true, avahi
 }:
 
 let
diff --git a/pkgs/development/libraries/png++/default.nix b/pkgs/development/libraries/png++/default.nix
index dfd74e495e76..95be51f9f038 100644
--- a/pkgs/development/libraries/png++/default.nix
+++ b/pkgs/development/libraries/png++/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, libpng
-, docSupport ? true, doxygen ? null
+, docSupport ? true, doxygen
 }:
 assert docSupport -> doxygen != null;
 
diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index c195b467ad63..363209eb43d3 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -23,8 +23,8 @@
 , zlib
 , withData ? true, poppler_data
 , qt5Support ? false, libsForQt5
-, introspectionSupport ? false, gobject-introspection ? null
-, utils ? false, nss ? null
+, introspectionSupport ? false, gobject-introspection
+, utils ? false, nss
 , minimal ? false
 , suffix ? "glib"
 }:
diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
index 862d23c87698..58498100ec3b 100644
--- a/pkgs/development/libraries/qscintilla/default.nix
+++ b/pkgs/development/libraries/qscintilla/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchurl, unzip
-, qt4 ? null, qmake4Hook ? null
+, qt4, qmake4Hook
 , withQt5 ? false, libsForQt5
 , fixDarwinDylibNames
 }:
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 0d0bef342b02..88c8a641a227 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -14,8 +14,8 @@
   zlib,
 
   # optional dependencies
-  cups ? null, libmysqlclient ? null, postgresql ? null,
-  withGtk3 ? false, dconf ? null, gtk3 ? null,
+  cups, libmysqlclient, postgresql,
+  withGtk3 ? false, dconf, gtk3,
 
   # options
   libGLSupported ? !stdenv.isDarwin,
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 729c5f388f99..5f32b5fe5303 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -16,7 +16,7 @@
 , enableProprietaryCodecs ? true
 , gn
 , cups, darwin, openbsm, runCommand, xcbuild, writeScriptBin
-, ffmpeg ? null
+, ffmpeg
 , lib, stdenv, fetchpatch
 , version ? null
 , qtCompatVersion
diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
index 76b93854959c..1c4b3e5b5211 100644
--- a/pkgs/development/libraries/qtkeychain/default.nix
+++ b/pkgs/development/libraries/qtkeychain/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, qt4 ? null
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, qt4
 , withQt5 ? false, libsForQt5
-, darwin ? null
+, darwin
 , libsecret
 }:
 
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix
index 5ec1acdf21e9..719532d52dd9 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-with-drivers.nix
@@ -1,4 +1,4 @@
-{ buildEnv, indilib ? indilib, pname ? "indi-with-drivers", version ? null, extraDrivers ? null }:
+{ buildEnv, indilib, pname ? "indi-with-drivers", version, extraDrivers }:
 
 buildEnv {
   name = "${pname}-${version}";
diff --git a/pkgs/development/libraries/science/math/caffe2/default.nix b/pkgs/development/libraries/science/math/caffe2/default.nix
index fe9a8b671459..bc55909ee8f6 100644
--- a/pkgs/development/libraries/science/math/caffe2/default.nix
+++ b/pkgs/development/libraries/science/math/caffe2/default.nix
@@ -5,15 +5,15 @@
 , python, future, six, python-protobuf, numpy, pydot
 , eigen
 , doxygen
-, useCuda ? (config.cudaSupport or false), cudatoolkit ? null
-, useCudnn ? (config.cudnnSupport or false), cudnn ? null
+, useCuda ? (config.cudaSupport or false), cudatoolkit
+, useCudnn ? (config.cudnnSupport or false), cudnn
 , useOpenmp ? false, openmp ? null
-, useOpencv3 ? true, opencv3 ? null
-, useLeveldb ? false, leveldb ? null
-, useLmdb ? true, lmdb ? null
-, useRocksdb ? false, rocksdb ? null
-, useZeromq ? false, zeromq ? null
-, useMpi ? false, mpi ? null
+, useOpencv3 ? true, opencv3
+, useLeveldb ? false, leveldb
+, useLmdb ? true, lmdb
+, useRocksdb ? false, rocksdb
+, useZeromq ? false, zeromq
+, useMpi ? false, mpi
 # TODO: distributed computations
 #, useGloo ? false
 #, useNccl ? false
diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index e2331d89751a..f27be32db404 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, zlib, interactive ? false, readline ? null, ncurses ? null
+{ lib, stdenv, fetchurl, zlib, interactive ? false, readline, ncurses
 , python3Packages
 }:
 
diff --git a/pkgs/development/libraries/srtp/default.nix b/pkgs/development/libraries/srtp/default.nix
index 0dbfef2c6394..ffc301ea0371 100644
--- a/pkgs/development/libraries/srtp/default.nix
+++ b/pkgs/development/libraries/srtp/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, pkg-config
-, openssl ? null, libpcap ? null
+, openssl, libpcap
 }:
 
 with lib;
diff --git a/pkgs/development/libraries/tachyon/default.nix b/pkgs/development/libraries/tachyon/default.nix
index fa6ca0141815..2c075bb9ed67 100644
--- a/pkgs/development/libraries/tachyon/default.nix
+++ b/pkgs/development/libraries/tachyon/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv
 , fetchurl
-, Carbon ? null
-, libjpeg ? null
-, libpng ? null
+, Carbon
+, libjpeg
+, libpng
 , withJpegSupport ? true # support jpeg output
 , withPngSupport ? true # support png output
 }:
diff --git a/pkgs/development/libraries/ucommon/default.nix b/pkgs/development/libraries/ucommon/default.nix
index 7306243bca9d..0e899fc6c5a8 100644
--- a/pkgs/development/libraries/ucommon/default.nix
+++ b/pkgs/development/libraries/ucommon/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config
-, openssl ? null, zlib ? null, gnutls ? null
+, openssl, zlib, gnutls
 }:
 
 let
diff --git a/pkgs/development/libraries/waylandpp/default.nix b/pkgs/development/libraries/waylandpp/default.nix
index 0aa77b771e48..2ced57cd8b87 100644
--- a/pkgs/development/libraries/waylandpp/default.nix
+++ b/pkgs/development/libraries/waylandpp/default.nix
@@ -8,7 +8,7 @@
 , libffi
 , buildPackages
 , docSupport ? true
-, doxygen ? null
+, doxygen
 }:
 
 assert docSupport -> doxygen != null;
diff --git a/pkgs/development/libraries/wiredtiger/default.nix b/pkgs/development/libraries/wiredtiger/default.nix
index b6064c42b5c9..565c08ac1ce3 100644
--- a/pkgs/development/libraries/wiredtiger/default.nix
+++ b/pkgs/development/libraries/wiredtiger/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, automake, autoconf, libtool
 
 # Optional Dependencies
-, lz4 ? null, snappy ? null, zlib ? null, bzip2 ? null, db ? null
-, gperftools ? null, leveldb ? null
+, lz4, snappy, zlib, bzip2, db
+, gperftools, leveldb
 }:
 
 with lib;
diff --git a/pkgs/development/libraries/wxwidgets/2.8/default.nix b/pkgs/development/libraries/wxwidgets/2.8/default.nix
index 8029477708df..e544b7798a7f 100644
--- a/pkgs/development/libraries/wxwidgets/2.8/default.nix
+++ b/pkgs/development/libraries/wxwidgets/2.8/default.nix
@@ -2,7 +2,7 @@
 , libX11, cairo
 , libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
 , withMesa ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
-, libGLU ? null, libGL ? null
+, libGLU, libGL
 , compat24 ? false, compat26 ? true, unicode ? true,
 }:
 
diff --git a/pkgs/development/libraries/wxwidgets/2.9/default.nix b/pkgs/development/libraries/wxwidgets/2.9/default.nix
index 5674f076beca..d846c31449e6 100644
--- a/pkgs/development/libraries/wxwidgets/2.9/default.nix
+++ b/pkgs/development/libraries/wxwidgets/2.9/default.nix
@@ -2,9 +2,9 @@
 , setfile
 , libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
 , withMesa ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
-, libGLU ? null, libGL ? null
+, libGLU, libGL
 , compat24 ? false, compat26 ? true, unicode ? true
-, Carbon ? null, Cocoa ? null, Kernel ? null, QuickTime ? null, AGL ? null
+, Carbon, Cocoa, Kernel, QuickTime, AGL
 }:
 
 assert withMesa -> libGLU != null && libGL != null;
diff --git a/pkgs/development/libraries/wxwidgets/3.1/default.nix b/pkgs/development/libraries/wxwidgets/3.1/default.nix
index cab0197c9390..8a586404ad0c 100644
--- a/pkgs/development/libraries/wxwidgets/3.1/default.nix
+++ b/pkgs/development/libraries/wxwidgets/3.1/default.nix
@@ -14,19 +14,19 @@
 , setfile
 , libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
 , withMesa ? libGLSupported
-, libGLU ? null
-, libGL ? null
+, libGLU
+, libGL
 , compat28 ? false
 , compat30 ? true
 , unicode ? true
 , withGtk2 ? true
 , withWebKit ? false
-, webkitgtk ? null
-, AGL ? null
-, Carbon ? null
-, Cocoa ? null
-, Kernel ? null
-, QTKit ? null
+, webkitgtk
+, AGL
+, Carbon
+, Cocoa
+, Kernel
+, QTKit
 }:
 
 with lib;
diff --git a/pkgs/development/misc/msp430/mspdebug.nix b/pkgs/development/misc/msp430/mspdebug.nix
index 122b3cec4b72..3b43fb1babf4 100644
--- a/pkgs/development/misc/msp430/mspdebug.nix
+++ b/pkgs/development/misc/msp430/mspdebug.nix
@@ -2,11 +2,11 @@
 , fetchFromGitHub
 , autoPatchelfHook
 , libusb-compat-0_1
-, readline ? null
+, readline
 , enableReadline ? true
-, hidapi ? null
-, pkg-config ? null
-, mspds ? null
+, hidapi
+, pkg-config
+, mspds
 , enableMspds ? false
 }:
 
diff --git a/pkgs/development/misc/msp430/mspds/default.nix b/pkgs/development/misc/msp430/mspds/default.nix
index 2481b50bfbef..29d8657a8783 100644
--- a/pkgs/development/misc/msp430/mspds/default.nix
+++ b/pkgs/development/misc/msp430/mspds/default.nix
@@ -3,7 +3,7 @@
 , fetchurl, unzip
 , boost, pugixml
 , hidapi
-, libusb1 ? null
+, libusb1
 }:
 
 with lib;
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index a13b98cf945c..a2d86a854986 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -1,5 +1,5 @@
-{ config, pkgs ? import <nixpkgs> {}, pkgsHostHost ? pkgs.pkgsHostHost
-, pkgs_i686 ? import <nixpkgs> { system = "i686-linux"; }
+{ config, pkgs, pkgsHostHost ? pkgs.pkgsHostHost
+, pkgs_i686
 , licenseAccepted ? config.android_sdk.accept_license or false
 }:
 
diff --git a/pkgs/development/ocaml-modules/nocrypto/default.nix b/pkgs/development/ocaml-modules/nocrypto/default.nix
index 055e6db3a645..25d50127c6a6 100644
--- a/pkgs/development/ocaml-modules/nocrypto/default.nix
+++ b/pkgs/development/ocaml-modules/nocrypto/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchurl, fetchpatch, ocaml, findlib, ocamlbuild, topkg
 , cpuid, ocb-stubblr, sexplib
 , cstruct, zarith, ppx_sexp_conv, ppx_deriving, writeScriptBin
-, cstruct-lwt ? null
+, cstruct-lwt
 }:
 
 with lib;
diff --git a/pkgs/development/ocaml-modules/notty/default.nix b/pkgs/development/ocaml-modules/notty/default.nix
index 8e1c5f38cb5d..8e635d435200 100644
--- a/pkgs/development/ocaml-modules/notty/default.nix
+++ b/pkgs/development/ocaml-modules/notty/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchurl, ocaml, findlib, ocamlbuild, topkg, ocb-stubblr
 , result, uucp, uuseg, uutf
-, lwt     ? null }:
+, lwt     }:
 
 with lib;
 
diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index a5a78c332ab2..78209f7c390b 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -1,7 +1,7 @@
 { gui ? true,
   buildPythonPackage, fetchFromGitHub, lib,
   sphinx, lxml, isodate, numpy, openpyxl,
-  tkinter ? null, py3to2, isPy3k, python,
+  tkinter, py3to2, isPy3k, python,
   ... }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index c8b8210f6503..6c56c0bb86f1 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -4,7 +4,7 @@
 , botocore
 , jmespath
 , s3transfer
-, futures ? null
+, futures
 , docutils
 , nose
 , mock
diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
index dee6c2ab499e..da86605fba17 100644
--- a/pkgs/development/python-modules/cmd2/default.nix
+++ b/pkgs/development/python-modules/cmd2/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchPypi, buildPythonPackage, pythonOlder, isPy3k
 , pyperclip, six, pyparsing, vim, wcwidth, colorama, attrs
-, contextlib2 ? null, typing ? null, setuptools-scm
-, pytest, mock ? null, pytest-mock
+, contextlib2, typing, setuptools-scm
+, pytest, mock, pytest-mock
 , which, glibcLocales
 }:
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
index d3cbc94f7153..67931eb29224 100644
--- a/pkgs/development/python-modules/cvxopt/default.nix
+++ b/pkgs/development/python-modules/cvxopt/default.nix
@@ -5,9 +5,9 @@
 , python
 , blas, lapack # build segfaults with 64-bit blas
 , suitesparse
-, glpk ? null
-, gsl ? null
-, fftw ? null
+, glpk
+, gsl
+, fftw
 , withGlpk ? true
 , withGsl ? true
 , withFftw ? true
diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index a24f726e346d..e3d704efbe04 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -4,7 +4,7 @@
 , pythonOlder
 , decorator
 , requests
-, typing ? null
+, typing
 , configparser
 , click
 , freezegun
diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
index 0110db18c4c3..1e281439a4a7 100644
--- a/pkgs/development/python-modules/flake8/default.nix
+++ b/pkgs/development/python-modules/flake8/default.nix
@@ -1,6 +1,6 @@
 { lib, buildPythonPackage, fetchPypi, pythonOlder
 , mock, pytest, pytest-runner
-, configparser, enum34, mccabe, pycodestyle, pyflakes, functools32, typing ? null, importlib-metadata
+, configparser, enum34, mccabe, pycodestyle, pyflakes, functools32, typing, importlib-metadata
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index 9e5921bb412d..b2dc1ed17274 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchPypi, isPy27, python, buildPythonPackage, pythonOlder
 , numpy, hdf5, cython, six, pkgconfig, unittest2, fetchpatch
-, mpi4py ? null, openssh, pytestCheckHook, cached-property }:
+, mpi4py, openssh, pytestCheckHook, cached-property }:
 
 assert hdf5.mpiSupport -> mpi4py != null && hdf5.mpi == mpi4py.mpi;
 
diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
index f726340b7c88..333340f78d45 100644
--- a/pkgs/development/python-modules/hoomd-blue/default.nix
+++ b/pkgs/development/python-modules/hoomd-blue/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchgit
 , cmake, pkgconfig
 , python
-, mpi ? null
+, mpi
 }:
 
 let components = {
diff --git a/pkgs/development/python-modules/hyperlink/default.nix b/pkgs/development/python-modules/hyperlink/default.nix
index 21927683b18b..675dc087fdb6 100644
--- a/pkgs/development/python-modules/hyperlink/default.nix
+++ b/pkgs/development/python-modules/hyperlink/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , isPy27
 , idna
-, typing ? null
+, typing
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index 46306feb9367..92cedfa567f0 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -5,7 +5,7 @@
 , numpy
 , scipy
 , scikit-learn
-, llvmPackages ? null
+, llvmPackages
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index 58ae09af14b9..a45ce0fff229 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -9,10 +9,14 @@
 , testpath
 , tqdm
 , callPackage
+, pkgs
+, nodejs
 }:
 
 let
-  node = callPackage ./node {};
+  node = callPackage ./node {
+    inherit pkgs nodejs;
+  };
 in buildPythonPackage rec {
   pname = "panel";
   version = "0.11.3";
diff --git a/pkgs/development/python-modules/pathlib2/default.nix b/pkgs/development/python-modules/pathlib2/default.nix
index b21536060d3a..6e04f2e7a030 100644
--- a/pkgs/development/python-modules/pathlib2/default.nix
+++ b/pkgs/development/python-modules/pathlib2/default.nix
@@ -3,9 +3,9 @@
 , fetchPypi
 , six
 , pythonOlder
-, scandir ? null
+, scandir
 , glibcLocales
-, mock ? null
+, mock
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pecan/default.nix b/pkgs/development/python-modules/pecan/default.nix
index d610561b3e6f..f2914a27dbc2 100644
--- a/pkgs/development/python-modules/pecan/default.nix
+++ b/pkgs/development/python-modules/pecan/default.nix
@@ -6,7 +6,7 @@
 # Python deps
 , logutils
 , Mako
-, singledispatch ? null
+, singledispatch
 , six
 , webtest
 # Test Inputs
diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
index e3e66294a8f5..60c6f333275b 100644
--- a/pkgs/development/python-modules/protobuf/default.nix
+++ b/pkgs/development/python-modules/protobuf/default.nix
@@ -5,7 +5,7 @@
 , buildPythonPackage
 , isPy37
 , protobuf
-, google-apputils ? null
+, google-apputils
 , six
 , pyext
 , libcxx
diff --git a/pkgs/development/python-modules/purepng/default.nix b/pkgs/development/python-modules/purepng/default.nix
index 3615935b88ec..c01b40996419 100644
--- a/pkgs/development/python-modules/purepng/default.nix
+++ b/pkgs/development/python-modules/purepng/default.nix
@@ -3,8 +3,8 @@
 , python
 , fetchFromGitHub
 , fetchpatch
-, cython ? null
-, numpy ? null
+, cython
+, numpy
 }:
 
 buildPythonPackage {
diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
index f022eba58571..98b893b87617 100644
--- a/pkgs/development/python-modules/python-language-server/default.nix
+++ b/pkgs/development/python-modules/python-language-server/default.nix
@@ -1,18 +1,18 @@
 { lib, buildPythonPackage, fetchFromGitHub, pythonAtLeast, pythonOlder, isPy27
-, backports_functools_lru_cache ? null, configparser ? null, futures ? null, future, jedi, pluggy, python-jsonrpc-server, flake8
+, backports_functools_lru_cache, configparser, futures, future, jedi, pluggy, python-jsonrpc-server, flake8
 , pytestCheckHook, mock, pytest-cov, coverage, setuptools, ujson, flaky
 , # Allow building a limited set of providers, e.g. ["pycodestyle"].
   providers ? ["*"]
   # The following packages are optional and
   # can be overwritten with null as your liking.
-, autopep8 ? null
-, mccabe ? null
-, pycodestyle ? null
-, pydocstyle ? null
-, pyflakes ? null
-, pylint ? null
-, rope ? null
-, yapf ? null
+, autopep8
+, mccabe
+, pycodestyle
+, pydocstyle
+, pyflakes
+, pylint
+, rope
+, yapf
 }:
 
 let
diff --git a/pkgs/development/python-modules/ruamel_yaml/0.16.nix b/pkgs/development/python-modules/ruamel_yaml/0.16.nix
index ed2ddf330659..2abe1044ff0a 100644
--- a/pkgs/development/python-modules/ruamel_yaml/0.16.nix
+++ b/pkgs/development/python-modules/ruamel_yaml/0.16.nix
@@ -2,8 +2,8 @@
 , buildPythonPackage
 , fetchPypi
 , ruamel_base
-, ruamel_ordereddict ? null
-, ruamel_yaml_clib ? null
+, ruamel_ordereddict
+, ruamel_yaml_clib
 , isPy3k
 , isPyPy
 }:
diff --git a/pkgs/development/python-modules/ruamel_yaml/default.nix b/pkgs/development/python-modules/ruamel_yaml/default.nix
index 863b62c1bcce..be03848809bc 100644
--- a/pkgs/development/python-modules/ruamel_yaml/default.nix
+++ b/pkgs/development/python-modules/ruamel_yaml/default.nix
@@ -2,8 +2,8 @@
 , buildPythonPackage
 , fetchPypi
 , ruamel_base
-, ruamel_ordereddict ? null
-, ruamel_yaml_clib ? null
+, ruamel_ordereddict
+, ruamel_yaml_clib
 , isPy3k
 , isPyPy
 }:
diff --git a/pkgs/development/python-modules/s3transfer/default.nix b/pkgs/development/python-modules/s3transfer/default.nix
index e41e4165b9cb..5c94ecb22c4f 100644
--- a/pkgs/development/python-modules/s3transfer/default.nix
+++ b/pkgs/development/python-modules/s3transfer/default.nix
@@ -9,7 +9,7 @@
 , wheel
 , unittest2
 , botocore
-, futures ? null
+, futures
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 3aaff20a9eaa..1ffd1f9f60d3 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -7,7 +7,7 @@
 , greenlet
 , importlib-metadata
 , mock
-, pysqlite ? null
+, pysqlite
 , pytestCheckHook
 }:
 
diff --git a/pkgs/development/python-modules/tornado/5.nix b/pkgs/development/python-modules/tornado/5.nix
index 2905f89dc0cc..da270331978d 100644
--- a/pkgs/development/python-modules/tornado/5.nix
+++ b/pkgs/development/python-modules/tornado/5.nix
@@ -2,11 +2,11 @@
 , python
 , buildPythonPackage
 , fetchPypi
-, backports_abc ? null
-, backports_ssl_match_hostname ? null
-, certifi ? null
-, singledispatch ? null
-, futures ? null
+, backports_abc
+, backports_ssl_match_hostname
+, certifi
+, singledispatch
+, futures
 , isPy27
 }:
 
diff --git a/pkgs/development/tools/haskell/lambdabot/default.nix b/pkgs/development/tools/haskell/lambdabot/default.nix
index 5e372b4f3874..a34a3b622519 100644
--- a/pkgs/development/tools/haskell/lambdabot/default.nix
+++ b/pkgs/development/tools/haskell/lambdabot/default.nix
@@ -1,7 +1,7 @@
 { lib, haskellLib, makeWrapper, haskellPackages
 , mueval
 , withDjinn ? true
-, aspell ? null
+, aspell
 , packages ? (pkgs: [])
 , modules ? "oldDefaultModules"
 , configuration ? "[]"
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index a4233886a854..86d916d6edfa 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -5,7 +5,7 @@
 , enableShared ? !stdenv.hostPlatform.isStatic
 , noSysDirs
 , gold ? true
-, bison ? null
+, bison
 , flex
 , texinfo
 , perl
diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index ffe1fa3662f8..cfd1314fd70d 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -6,8 +6,8 @@
 # Run time
 , ncurses, readline, gmp, mpfr, expat, libipt, zlib, dejagnu
 
-, pythonSupport ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isCygwin, python3 ? null
-, guile ? null
+, pythonSupport ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isCygwin, python3
+, guile
 , safePaths ? [
    # $debugdir:$datadir/auto-load are whitelisted by default by GDB
    "$debugdir" "$datadir/auto-load"
diff --git a/pkgs/development/tools/misc/srecord/default.nix b/pkgs/development/tools/misc/srecord/default.nix
index d986ef052433..3b021346ff7f 100644
--- a/pkgs/development/tools/misc/srecord/default.nix
+++ b/pkgs/development/tools/misc/srecord/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, boost, libtool, groff, ghostscript, libgcrypt ? null }:
+{ lib, stdenv, fetchurl, boost, libtool, groff, ghostscript, libgcrypt }:
 
 stdenv.mkDerivation rec {
   pname = "srecord";
diff --git a/pkgs/development/tools/misc/ycmd/default.nix b/pkgs/development/tools/misc/ycmd/default.nix
index cf4fe39754fc..741c266e0ad4 100644
--- a/pkgs/development/tools/misc/ycmd/default.nix
+++ b/pkgs/development/tools/misc/ycmd/default.nix
@@ -1,10 +1,10 @@
 { stdenv, lib, fetchgit, cmake, llvmPackages, boost, python
-, gocode ? null
-, godef ? null
-, gotools ? null
-, nodePackages ? null
-, rustracerd ? null
-, fixDarwinDylibNames, Cocoa ? null
+, gocode
+, godef
+, gotools
+, nodePackages
+, rustracerd
+, fixDarwinDylibNames, Cocoa
 }:
 
 stdenv.mkDerivation {
diff --git a/pkgs/development/tools/rund/default.nix b/pkgs/development/tools/rund/default.nix
index 186e044318e0..63c6422c1a0b 100644
--- a/pkgs/development/tools/rund/default.nix
+++ b/pkgs/development/tools/rund/default.nix
@@ -1,4 +1,4 @@
-{stdenv, lib, fetchFromGitHub, ldc ? null, dcompiler ? ldc }:
+{stdenv, lib, fetchFromGitHub, ldc, dcompiler ? ldc }:
 
 assert dcompiler != null;
 
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
index 24ef1e85751e..967cdcbcdf01 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
@@ -1,6 +1,6 @@
-{ pkgs ? import <nixpkgs> {}
-, nodejs ? pkgs.nodejs
-, yarn ? pkgs.yarn
+{ pkgs
+, nodejs
+, yarn
 }:
 
 let
diff --git a/pkgs/games/arx-libertatis/default.nix b/pkgs/games/arx-libertatis/default.nix
index 945ebf7b785e..6cf9ca54b343 100644
--- a/pkgs/games/arx-libertatis/default.nix
+++ b/pkgs/games/arx-libertatis/default.nix
@@ -2,10 +2,10 @@
 , openal, glm, freetype, libGLU, SDL2, epoxy
 , dejavu_fonts, inkscape, optipng, imagemagick
 , withCrashReporter ? !stdenv.isDarwin
-,   qtbase ? null
-,   wrapQtAppsHook ? null
-,   curl ? null
-,   gdb  ? null
+,   qtbase
+,   wrapQtAppsHook
+,   curl
+,   gdb
 }:
 
 with lib;
diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
index 11ac23fcef3a..77491f4bacff 100644
--- a/pkgs/games/crawl/default.nix
+++ b/pkgs/games/crawl/default.nix
@@ -3,7 +3,7 @@
 , tileMode ? false, enableSound ? tileMode, buildPackages
 
 # MacOS / Darwin builds
-, darwin ? null
+, darwin
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/games/easyrpg-player/default.nix b/pkgs/games/easyrpg-player/default.nix
index 81968d25e3dc..4f5c533ed958 100644
--- a/pkgs/games/easyrpg-player/default.nix
+++ b/pkgs/games/easyrpg-player/default.nix
@@ -1,7 +1,7 @@
-{ lib, stdenv, fetchFromGitHub, cmake, doxygen ? null, pkg-config, freetype ? null, glib, harfbuzz ? null
-, liblcf, libpng, libsndfile ? null, libvorbis ? null, libxmp ? null
+{ lib, stdenv, fetchFromGitHub, cmake, doxygen, pkg-config, freetype, glib, harfbuzz
+, liblcf, libpng, libsndfile, libvorbis, libxmp
 , libXcursor, libXext, libXi, libXinerama, libXrandr, libXScrnSaver, libXxf86vm
-, mpg123 ? null, opusfile ? null, pcre, pixman, SDL2_mixer, speexdsp ? null, wildmidi ? null, zlib }:
+, mpg123, opusfile, pcre, pixman, SDL2_mixer, speexdsp, wildmidi, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "easyrpg-player";
diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
index 254c01fdf1b6..69d7a9c67eb6 100644
--- a/pkgs/games/minecraft/default.nix
+++ b/pkgs/games/minecraft/default.nix
@@ -28,8 +28,8 @@
 , libpulseaudio
 , libuuid
 , systemd
-, flite ? null
-, libXxf86vm ? null
+, flite
+, libXxf86vm
 }:
 let
   desktopItem = makeDesktopItem {
diff --git a/pkgs/games/prboom/default.nix b/pkgs/games/prboom/default.nix
index 8adc9645b7ae..2b245ed5a829 100644
--- a/pkgs/games/prboom/default.nix
+++ b/pkgs/games/prboom/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, SDL, SDL_mixer, SDL_net
-, libGLU ? null
-, libGL ? null
+, libGLU
+, libGL
 , useOpenGL ? stdenv.hostPlatform == stdenv.buildPlatform
 }:
 
diff --git a/pkgs/games/residualvm/default.nix b/pkgs/games/residualvm/default.nix
index 9a836c595087..6de510f7471e 100644
--- a/pkgs/games/residualvm/default.nix
+++ b/pkgs/games/residualvm/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, SDL, zlib, libmpeg2, libmad, libogg, libvorbis, flac, alsa-lib
 , libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
-, openglSupport ? libGLSupported, libGLU, libGL ? null
+, openglSupport ? libGLSupported, libGLU, libGL
 }:
 
 assert openglSupport -> libGL != null && libGLU != null;
diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
index 21aca5730628..4480dd2c1037 100644
--- a/pkgs/games/spring/default.nix
+++ b/pkgs/games/spring/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, cmake, xz, boost, libdevil, zlib, p7zip
 , openal, libvorbis, glew, freetype, xorg, SDL2, libGLU, libGL
 , asciidoc, docbook_xsl, docbook_xsl_ns, curl, makeWrapper
-, jdk ? null, python ? null, systemd, libunwind, which, minizip
+, jdk, python, systemd, libunwind, which, minizip
 , withAI ? true # support for AI Interfaces and Skirmish AIs
 }:
 
diff --git a/pkgs/games/tintin/default.nix b/pkgs/games/tintin/default.nix
index 73070db244f0..bd4dcad76bd0 100644
--- a/pkgs/games/tintin/default.nix
+++ b/pkgs/games/tintin/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, lib, zlib, pcre
-, tlsSupport ? true, gnutls ? null
+, tlsSupport ? true, gnutls
 # ^ set { tlsSupport = false; } to reduce closure size by ~= 18.6 MB
 }:
 
diff --git a/pkgs/games/tinyfugue/default.nix b/pkgs/games/tinyfugue/default.nix
index 763241f2909d..565af8945a2a 100644
--- a/pkgs/games/tinyfugue/default.nix
+++ b/pkgs/games/tinyfugue/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, ncurses, zlib
-, openssl ? null
+, openssl
 , sslSupport ? true
 }:
 
diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index 3812ae500e5c..b7b99e7ee4f1 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -13,10 +13,10 @@
 , acl
 , gmp
 , darwin
-, libusb1 ? null
-, gnutls ? null
-, avahi ? null
-, libpaper ? null
+, libusb1
+, gnutls
+, avahi
+, libpaper
 , coreutils
 }:
 
diff --git a/pkgs/misc/emulators/dolphin-emu/default.nix b/pkgs/misc/emulators/dolphin-emu/default.nix
index c2d73d3e7fff..e1689853ac9c 100644
--- a/pkgs/misc/emulators/dolphin-emu/default.nix
+++ b/pkgs/misc/emulators/dolphin-emu/default.nix
@@ -28,7 +28,7 @@
 , curl
 , lzo
 , sfml
-, libpulseaudio ? null
+, libpulseaudio
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
index 8e08be28eda8..998e923265c9 100644
--- a/pkgs/misc/emulators/dolphin-emu/master.nix
+++ b/pkgs/misc/emulators/dolphin-emu/master.nix
@@ -3,7 +3,7 @@
 , libXrandr, libusb1, lzo, libpthreadstubs, libXext, libXxf86vm, libXinerama
 , libSM, libXdmcp, readline, openal, udev, libevdev, portaudio, curl, alsa-lib
 , miniupnpc, enet, mbedtls, soundtouch, sfml
-, vulkan-loader ? null, libpulseaudio ? null
+, vulkan-loader, libpulseaudio
 
 # - Inputs used for Darwin
 , CoreBluetooth, ForceFeedback, IOKit, OpenGL, libpng, hidapi }:
diff --git a/pkgs/misc/emulators/mednaffe/default.nix b/pkgs/misc/emulators/mednaffe/default.nix
index 8a11b633d28e..eff9819abf93 100644
--- a/pkgs/misc/emulators/mednaffe/default.nix
+++ b/pkgs/misc/emulators/mednaffe/default.nix
@@ -4,8 +4,8 @@
 , autoreconfHook
 , pkg-config
 , mednafen
-, gtk2 ? null
-, gtk3 ? null
+, gtk2
+, gtk3
 , wrapGAppsHook
 }:
 
diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
index 86ca803d965a..046fe8cf0f30 100644
--- a/pkgs/misc/emulators/retroarch/default.nix
+++ b/pkgs/misc/emulators/retroarch/default.nix
@@ -1,19 +1,19 @@
 { lib, stdenv, fetchFromGitHub, which, pkg-config, makeWrapper
 , ffmpeg, libGLU, libGL, freetype, libxml2, python3
 , libobjc, AppKit, Foundation
-, alsa-lib ? null
-, libdrm ? null
-, libpulseaudio ? null
-, libv4l ? null
-, libX11 ? null
-, libXdmcp ? null
-, libXext ? null
-, libXxf86vm ? null
-, mesa ? null
-, SDL2 ? null
-, udev ? null
-, enableNvidiaCgToolkit ? false, nvidia_cg_toolkit ? null
-, withVulkan ? stdenv.isLinux, vulkan-loader ? null
+, alsa-lib
+, libdrm
+, libpulseaudio
+, libv4l
+, libX11
+, libXdmcp
+, libXext
+, libXxf86vm
+, mesa
+, SDL2
+, udev
+, enableNvidiaCgToolkit ? false, nvidia_cg_toolkit
+, withVulkan ? stdenv.isLinux, vulkan-loader
 , fetchurl
 , wayland
 , libxkbcommon
diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
index f2e61d18ee2a..1a476e8fd21f 100644
--- a/pkgs/misc/emulators/wine/sources.nix
+++ b/pkgs/misc/emulators/wine/sources.nix
@@ -1,4 +1,4 @@
-{ pkgs ? import <nixpkgs> {} }:
+{ pkgs }:
 ## we default to importing <nixpkgs> here, so that you can use
 ## a simple shell command to insert new sha256's into this file
 ## e.g. with emacs C-u M-x shell-command
diff --git a/pkgs/misc/emulators/yabause/default.nix b/pkgs/misc/emulators/yabause/default.nix
index 17b7b563c15f..f867e5811375 100644
--- a/pkgs/misc/emulators/yabause/default.nix
+++ b/pkgs/misc/emulators/yabause/default.nix
@@ -1,5 +1,5 @@
 { mkDerivation, lib, fetchurl, cmake, pkg-config, qtbase, qt5, libGLU, libGL
-, freeglut ? null, openal ? null, SDL2 ? null }:
+, freeglut, openal, SDL2 }:
 
 mkDerivation rec {
   pname = "yabause";
diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index 760ec2bc0534..7d213cf77795 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -1,8 +1,8 @@
 { config, stdenv, lib, fetchurl, pkg-config, zlib, expat, openssl, autoconf
 , libjpeg, libpng, libtiff, freetype, fontconfig, libpaper, jbig2dec
 , libiconv, ijs, lcms2, fetchpatch
-, cupsSupport ? config.ghostscript.cups or (!stdenv.isDarwin), cups ? null
-, x11Support ? cupsSupport, xlibsWrapper ? null # with CUPS, X11 only adds very little
+, cupsSupport ? config.ghostscript.cups or (!stdenv.isDarwin), cups
+, x11Support ? cupsSupport, xlibsWrapper # with CUPS, X11 only adds very little
 }:
 
 assert x11Support -> xlibsWrapper != null;
diff --git a/pkgs/misc/gnash/default.nix b/pkgs/misc/gnash/default.nix
index 9f5f022b8538..7d841b96693b 100644
--- a/pkgs/misc/gnash/default.nix
+++ b/pkgs/misc/gnash/default.nix
@@ -4,24 +4,24 @@
 , libpng, libjpeg, giflib, speex, atk
 
 # renderers
-, enableAGG    ? true,  agg   ? null
-, enableCairo  ? false, cairo ? null
+, enableAGG    ? true,  agg
+, enableCairo  ? false, cairo
 , enableOpenGL ? false
-, libGLU ? null
-, libGL  ? null
+, libGLU
+, libGL
 
 # GUI toolkits
-, enableGTK ? true,  gtk2 ? null, gnome2 ? null
+, enableGTK ? true,  gtk2, gnome2
 , enableSDL ? false
-, enableQt  ? false, qt4  ? null
+, enableQt  ? false, qt4
 
 # media
-, enableFFmpeg   ? true, ffmpeg_2 ? null
+, enableFFmpeg   ? true, ffmpeg_2
 
 # misc
-, enableJemalloc ? true, jemalloc ? null
+, enableJemalloc ? true, jemalloc
 , enableHwAccel  ? true
-, enablePlugins  ? false, xulrunner ? null, npapi_sdk ? null
+, enablePlugins  ? false, xulrunner, npapi_sdk
 }:
 
 with lib;
diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index 7474a304f032..8a5b969ac997 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -5,8 +5,8 @@
 , aften, AudioUnit, CoreAudio, libobjc, Accelerate
 
 # Optional Dependencies
-, dbus ? null, libffado ? null, alsa-lib ? null
-, libopus ? null
+, dbus, libffado, alsa-lib
+, libopus
 
 # Extra options
 , prefix ? ""
diff --git a/pkgs/misc/jackaudio/jack1.nix b/pkgs/misc/jackaudio/jack1.nix
index aebe32497c1d..0a14b976a8a4 100644
--- a/pkgs/misc/jackaudio/jack1.nix
+++ b/pkgs/misc/jackaudio/jack1.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, pkg-config
 
 # Optional Dependencies
-, alsa-lib ? null, db ? null, libuuid ? null, libffado ? null, celt ? null
+, alsa-lib, db, libuuid, libffado, celt
 }:
 
 let
diff --git a/pkgs/misc/screensavers/xlockmore/default.nix b/pkgs/misc/screensavers/xlockmore/default.nix
index 600528a79444..61d526a986a0 100644
--- a/pkgs/misc/screensavers/xlockmore/default.nix
+++ b/pkgs/misc/screensavers/xlockmore/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, pam ? null, libX11, libXext, libXinerama
+{ stdenv, lib, fetchurl, pam, libX11, libXext, libXinerama
 , libXdmcp, libXt, autoreconfHook }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/misc/tpm2-pkcs11/default.nix b/pkgs/misc/tpm2-pkcs11/default.nix
index 232b86b1e7ab..4769518e5689 100644
--- a/pkgs/misc/tpm2-pkcs11/default.nix
+++ b/pkgs/misc/tpm2-pkcs11/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchFromGitHub, substituteAll
 , pkg-config, autoreconfHook, autoconf-archive, makeWrapper, patchelf
 , tpm2-tss, tpm2-tools, opensc, openssl, sqlite, python37, glibc, libyaml
-, abrmdSupport ? true, tpm2-abrmd ? null
+, abrmdSupport ? true, tpm2-abrmd
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
index bace6f0689d9..850ab9842a49 100644
--- a/pkgs/os-specific/darwin/cctools/port.nix
+++ b/pkgs/os-specific/darwin/cctools/port.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, autoconf, automake, libtool, autoreconfHook
 , installShellFiles
 , libuuid
-, libobjc ? null, maloader ? null
+, libobjc, maloader
 , enableTapiSupport ? true, libtapi
 }:
 
diff --git a/pkgs/os-specific/linux/alsa-project/alsa-plugins/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-plugins/default.nix
index 747979b1037c..fa039a376eb8 100644
--- a/pkgs/os-specific/linux/alsa-project/alsa-plugins/default.nix
+++ b/pkgs/os-specific/linux/alsa-project/alsa-plugins/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, lib, pkg-config, alsa-lib, libogg, libpulseaudio ? null, libjack2 ? null }:
+{ stdenv, fetchurl, lib, pkg-config, alsa-lib, libogg, libpulseaudio, libjack2 }:
 
 stdenv.mkDerivation rec {
   pname = "alsa-plugins";
diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
index 13dd8302b18d..0b7887bf33fb 100644
--- a/pkgs/os-specific/linux/amdgpu-pro/default.nix
+++ b/pkgs/os-specific/linux/amdgpu-pro/default.nix
@@ -2,7 +2,7 @@
 , xorg, patchelf, openssl, libdrm, udev
 , libxcb, libxshmfence, epoxy, perl, zlib
 , ncurses
-, libsOnly ? false, kernel ? null
+, libsOnly ? false, kernel
 }:
 
 assert (!libsOnly) -> kernel != null;
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 9bd8890e7134..e144c11f0ad0 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -10,31 +10,31 @@
 # optional features with extra dependencies
 
 # ouch, this is ugly, but this gives the man page
-, docsSupport         ? true, docbook2x, libxslt ? null
-                            , man ? null, less ? null
-                            , docbook_xsl ? null , docbook_xml_dtd_44 ? null
+, docsSupport         ? true, docbook2x, libxslt
+                            , man, less
+                            , docbook_xsl , docbook_xml_dtd_44
 
-, ncursesSupport      ? true      , ncurses       ? null
-, x11Support          ? true      , xlibsWrapper           ? null
-, xdamageSupport      ? x11Support, libXdamage    ? null
+, ncursesSupport      ? true      , ncurses
+, x11Support          ? true      , xlibsWrapper
+, xdamageSupport      ? x11Support, libXdamage
 , doubleBufferSupport ? x11Support
-, imlib2Support       ? x11Support, imlib2        ? null
+, imlib2Support       ? x11Support, imlib2
 
-, luaSupport          ? true      , lua           ? null
+, luaSupport          ? true      , lua
 , luaImlib2Support    ? luaSupport && imlib2Support
-, luaCairoSupport     ? luaSupport && x11Support, cairo ? null
-, toluapp ? null
+, luaCairoSupport     ? luaSupport && x11Support, cairo
+, toluapp
 
-, wirelessSupport     ? true      , wirelesstools ? null
-, nvidiaSupport       ? false     , libXNVCtrl ? null
-, pulseSupport        ? config.pulseaudio or false, libpulseaudio ? null
+, wirelessSupport     ? true      , wirelesstools
+, nvidiaSupport       ? false     , libXNVCtrl
+, pulseSupport        ? config.pulseaudio or false, libpulseaudio
 
-, curlSupport         ? true      , curl ? null
+, curlSupport         ? true      , curl
 , rssSupport          ? curlSupport
 , weatherMetarSupport ? curlSupport
 , weatherXoapSupport  ? curlSupport
-, journalSupport      ? true, systemd ? null
-, libxml2 ? null
+, journalSupport      ? true, systemd
+, libxml2
 }:
 
 assert docsSupport         -> docbook2x != null && libxslt != null
diff --git a/pkgs/os-specific/linux/cryptodev/default.nix b/pkgs/os-specific/linux/cryptodev/default.nix
index f09679ba2128..03899f94a125 100644
--- a/pkgs/os-specific/linux/cryptodev/default.nix
+++ b/pkgs/os-specific/linux/cryptodev/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, lib, stdenv, kernel ? false }:
+{ fetchFromGitHub, lib, stdenv, kernel }:
 
 stdenv.mkDerivation rec {
   pname = "cryptodev-linux-1.12";
diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
index 04eccaf02435..0eb760079b8c 100644
--- a/pkgs/os-specific/linux/guvcview/default.nix
+++ b/pkgs/os-specific/linux/guvcview/default.nix
@@ -14,14 +14,14 @@
 , libpng
 , sfml
 , pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
-, libpulseaudio ? null
+, libpulseaudio
 , useQt ? false
-, qtbase ? null
-, wrapQtAppsHook ? null
+, qtbase
+, wrapQtAppsHook
 # can be turned off if used as a library
 , useGtk ? true
-, gtk3 ? null
-, wrapGAppsHook ? null
+, gtk3
+, wrapGAppsHook
 }:
 
 assert pulseaudioSupport -> libpulseaudio != null;
diff --git a/pkgs/os-specific/linux/hostapd/default.nix b/pkgs/os-specific/linux/hostapd/default.nix
index 5d4edc4f7e76..bb54528a7476 100644
--- a/pkgs/os-specific/linux/hostapd/default.nix
+++ b/pkgs/os-specific/linux/hostapd/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, pkg-config, libnl, openssl, sqlite ? null }:
+{ lib, stdenv, fetchurl, fetchpatch, pkg-config, libnl, openssl, sqlite }:
 
 stdenv.mkDerivation rec {
   pname = "hostapd";
diff --git a/pkgs/os-specific/linux/jfbview/default.nix b/pkgs/os-specific/linux/jfbview/default.nix
index da4135d8a806..03e850dd2e37 100644
--- a/pkgs/os-specific/linux/jfbview/default.nix
+++ b/pkgs/os-specific/linux/jfbview/default.nix
@@ -2,7 +2,7 @@
 , freetype, harfbuzz, jbig2dec, libjpeg, libX11, mupdf_1_17, ncurses, openjpeg
 , openssl
 
-, imageSupport ? true, imlib2 ? null }:
+, imageSupport ? true, imlib2 }:
 
 let
   package = if imageSupport
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 598dac90babe..ca55ff0cdd88 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -1,11 +1,11 @@
 { buildPackages
 , callPackage
 , perl
-, bison ? null
-, flex ? null
-, gmp ? null
-, libmpc ? null
-, mpfr ? null
+, bison
+, flex
+, gmp
+, libmpc
+, mpfr
 , lib
 , stdenv
 
diff --git a/pkgs/os-specific/linux/libcap/default.nix b/pkgs/os-specific/linux/libcap/default.nix
index 47fa7c05e792..602d39995998 100644
--- a/pkgs/os-specific/linux/libcap/default.nix
+++ b/pkgs/os-specific/linux/libcap/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, buildPackages, fetchurl, attr, perl, runtimeShell
-, usePam ? !isStatic, pam ? null
+, usePam ? !isStatic, pam
 , isStatic ? stdenv.hostPlatform.isStatic
 }:
 
diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
index fbf7e4bd995a..5346932fdc6d 100644
--- a/pkgs/os-specific/linux/libselinux/default.nix
+++ b/pkgs/os-specific/linux/libselinux/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pcre, pkg-config, libsepol
-, enablePython ? true, swig ? null, python3 ? null
+, enablePython ? true, swig, python3
 , fts
 }:
 
diff --git a/pkgs/os-specific/linux/libsemanage/default.nix b/pkgs/os-specific/linux/libsemanage/default.nix
index 11a6f2755d4c..4d6fc9e743a9 100644
--- a/pkgs/os-specific/linux/libsemanage/default.nix
+++ b/pkgs/os-specific/linux/libsemanage/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, bison, flex, libsepol, libselinux, bzip2, audit
-, enablePython ? true, swig ? null, python ? null
+, enablePython ? true, swig, python
 }:
 
 with lib;
diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index d822ceed714c..d8dbb3a04f52 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -7,7 +7,7 @@
 , thin-provisioning-tools, libaio
 , enableCmdlib ? false
 , enableDmeventd ? false
-, udev ? null
+, udev
 , nixosTests
 }:
 
diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
index e10af3abf923..e9fc0502d6be 100644
--- a/pkgs/os-specific/linux/lxc/default.nix
+++ b/pkgs/os-specific/linux/lxc/default.nix
@@ -2,8 +2,8 @@
 , docbook_xml_dtd_45, python3Packages, pam
 
 # Optional Dependencies
-, libapparmor ? null, gnutls ? null, libselinux ? null, libseccomp ? null
-, libcap ? null, systemd ? null
+, libapparmor, gnutls, libselinux, libseccomp
+, libcap, systemd
 }:
 
 with lib;
diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index ae175a363241..b6193bf45bb7 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchurl
-, linuxHeaders ? null
+, linuxHeaders
 , useBSDCompatHeaders ? true
 }:
 let
diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
index 431e0ed58b1f..1f4ad24c2011 100644
--- a/pkgs/os-specific/linux/prl-tools/default.nix
+++ b/pkgs/os-specific/linux/prl-tools/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, makeWrapper, p7zip
 , gawk, util-linux, xorg, glib, dbus-glib, zlib
-, kernel ? null, libsOnly ? false
+, kernel, libsOnly ? false
 , undmg, fetchurl
 }:
 
diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
index e20023b2b6eb..608fd8573579 100644
--- a/pkgs/os-specific/linux/shadow/default.nix
+++ b/pkgs/os-specific/linux/shadow/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, nixosTests, fetchpatch, fetchFromGitHub, autoreconfHook, libxslt
 , libxml2 , docbook_xml_dtd_45, docbook_xsl, itstool, flex, bison, runtimeShell
-, pam ? null, glibcCross ? null
+, pam, glibcCross
 }:
 
 let
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index a33bb3c1a1d6..0b7422c949b5 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -46,7 +46,7 @@
 , bzip2
 , pcre2
 , e2fsprogs
-, linuxHeaders ? stdenv.cc.libc.linuxHeaders
+, linuxHeaders
 , gnu-efi
 , iptables
 , withSelinux ? false
diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index 73f321f26318..4b169bf06bd1 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, zlib, shadow, libcap_ng
-, ncurses ? null, perl ? null, pam, systemd ? null, minimal ? false }:
+, ncurses, perl, pam, systemd, minimal ? false }:
 
 stdenv.mkDerivation rec {
   pname = "util-linux";
diff --git a/pkgs/servers/atlassian/confluence.nix b/pkgs/servers/atlassian/confluence.nix
index 2928688e5ddd..066c12546eb4 100644
--- a/pkgs/servers/atlassian/confluence.nix
+++ b/pkgs/servers/atlassian/confluence.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, lib, fetchurl, mysql_jdbc ? null
+{ stdenvNoCC, lib, fetchurl, mysql_jdbc
 , enableSSO ? false
 , crowdProperties ? null
 , withMysql ? true
diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
index 62b711af67a0..32ccaba1a1d3 100644
--- a/pkgs/servers/gpsd/default.nix
+++ b/pkgs/servers/gpsd/default.nix
@@ -3,8 +3,8 @@
 
 # optional deps for GUI packages
 , guiSupport ? true
-, dbus-glib ? null, libX11 ? null, libXt ? null, libXpm ? null, libXaw ? null, libXext ? null
-, gobject-introspection ? null, pango ? null, gdk-pixbuf ? null, atk ? null, wrapGAppsHook ? null
+, dbus-glib, libX11, libXt, libXpm, libXaw, libXext
+, gobject-introspection, pango, gdk-pixbuf, atk, wrapGAppsHook
 
 , libxslt, xmlto, gpsdUser ? "gpsd", gpsdGroup ? "dialout"
 , pps-tools
diff --git a/pkgs/servers/http/hiawatha/default.nix b/pkgs/servers/http/hiawatha/default.nix
index 950faf89bedb..03769cab0182 100644
--- a/pkgs/servers/http/hiawatha/default.nix
+++ b/pkgs/servers/http/hiawatha/default.nix
@@ -11,7 +11,7 @@
 , enableMonitor   ? false    # Support for the Hiawatha Monitor.
 , enableRproxy    ? true     # Reverse proxy support.
 , enableTomahawk  ? false    # Tomahawk, the Hiawatha command shell.
-, enableXslt      ? true, libxml2 ? null, libxslt ? null
+, enableXslt      ? true, libxml2, libxslt
 , enableToolkit   ? true     # The URL Toolkit.
 }:
 
diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
index f3238cc4bda9..a600f9b93f02 100644
--- a/pkgs/servers/http/unit/default.nix
+++ b/pkgs/servers/http/unit/default.nix
@@ -9,7 +9,7 @@
 , withPerldevel ? false, perldevel
 , withRuby_2_6 ? true, ruby_2_6
 , withRuby_2_7 ? false, ruby_2_7
-, withSSL ? true, openssl ? null
+, withSSL ? true, openssl
 , withIPv6 ? true
 , withDebug ? false
 }:
diff --git a/pkgs/servers/hylafaxplus/default.nix b/pkgs/servers/hylafaxplus/default.nix
index 04be8c63599d..ab8dffd1161e 100644
--- a/pkgs/servers/hylafaxplus/default.nix
+++ b/pkgs/servers/hylafaxplus/default.nix
@@ -18,10 +18,10 @@
 , util-linux
 , zlib
 ## optional packages (using `null` disables some functionality)
-, jbigkit ? null
-, lcms2 ? null  # for colored faxes
-, openldap ? null
-, pam ? null
+, jbigkit
+, lcms2  # for colored faxes
+, openldap
+, pam
 ## system-dependent settings that have to be hardcoded
 , maxgid ? 65534  # null -> try to auto-detect (bad on linux)
 , maxuid ? 65534  # null -> hardcoded value 60002
diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
index 8cfefcf9796d..39ffe13667c6 100644
--- a/pkgs/servers/keycloak/default.nix
+++ b/pkgs/servers/keycloak/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchzip, makeWrapper, jre, writeText, nixosTests
-, postgresql_jdbc ? null, mysql_jdbc ? null
+, postgresql_jdbc, mysql_jdbc
 }:
 
 let
diff --git a/pkgs/servers/mail/nullmailer/default.nix b/pkgs/servers/mail/nullmailer/default.nix
index 95263e435f02..df4c4b5631a4 100644
--- a/pkgs/servers/mail/nullmailer/default.nix
+++ b/pkgs/servers/mail/nullmailer/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, lib, tls ? true, gnutls ? null }:
+{ stdenv, fetchurl, lib, tls ? true, gnutls }:
 
 assert tls -> gnutls != null;
 
diff --git a/pkgs/servers/monitoring/plugins/wmiplus/default.nix b/pkgs/servers/monitoring/plugins/wmiplus/default.nix
index 00474e12b9ac..8a43d6a09f33 100644
--- a/pkgs/servers/monitoring/plugins/wmiplus/default.nix
+++ b/pkgs/servers/monitoring/plugins/wmiplus/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, makeWrapper, perlPackages, txt2man
 , monitoring-plugins
-, wmic-bin ? null }:
+, wmic-bin }:
 
 stdenv.mkDerivation rec {
   pname = "check-wmiplus";
diff --git a/pkgs/servers/shishi/default.nix b/pkgs/servers/shishi/default.nix
index 6737119d8812..ec2fa6fa4dde 100644
--- a/pkgs/servers/shishi/default.nix
+++ b/pkgs/servers/shishi/default.nix
@@ -2,7 +2,7 @@
 , libgcrypt, libgpgerror, libtasn1
 
 # Optional Dependencies
-, pam ? null, libidn ? null, gnutls ? null
+, pam, libidn, gnutls
 }:
 
 let
diff --git a/pkgs/shells/bash/4.4.nix b/pkgs/shells/bash/4.4.nix
index b3259466ddb1..c2a458810cf8 100644
--- a/pkgs/shells/bash/4.4.nix
+++ b/pkgs/shells/bash/4.4.nix
@@ -2,8 +2,8 @@
 , fetchurl, binutils ? null, bison, autoconf, util-linux
 
 # patch for cygwin requires readline support
-, interactive ? stdenv.isCygwin, readline70 ? null
-, withDocs ? false, texinfo ? null
+, interactive ? stdenv.isCygwin, readline70
+, withDocs ? false, texinfo
 }:
 
 with lib;
diff --git a/pkgs/shells/bash/5.1.nix b/pkgs/shells/bash/5.1.nix
index ddf2edfd1db6..836b8283c9ce 100644
--- a/pkgs/shells/bash/5.1.nix
+++ b/pkgs/shells/bash/5.1.nix
@@ -1,15 +1,15 @@
 { lib, stdenv
 , buildPackages
 , fetchurl
-, binutils ? null
+, binutils
 , bison
 , util-linux
 
   # patch for cygwin requires readline support
 , interactive ? stdenv.isCygwin
-, readline81 ? null
+, readline81
 , withDocs ? false
-, texinfo ? null
+, texinfo
 }:
 
 with lib;
diff --git a/pkgs/shells/rc/default.nix b/pkgs/shells/rc/default.nix
index af43c42dd4bd..99777983d6ff 100644
--- a/pkgs/shells/rc/default.nix
+++ b/pkgs/shells/rc/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, autoreconfHook
 , ncurses #acinclude.m4 wants headers for tgetent().
 , historySupport ? false
-, readline ? null
+, readline
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/tools/X11/setroot/default.nix b/pkgs/tools/X11/setroot/default.nix
index 014ac4c54be7..dc3fc7f85500 100644
--- a/pkgs/tools/X11/setroot/default.nix
+++ b/pkgs/tools/X11/setroot/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, libX11, imlib2
-, enableXinerama ? true, libXinerama ? null
+, enableXinerama ? true, libXinerama
 }:
 
 assert enableXinerama -> libXinerama != null;
diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index f10510051edb..1aa81ab181eb 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchgit, fetchFromGitHub
 , file, libxslt, docbook_xml_dtd_412, docbook_xsl, xmlto
 , w3m, gnugrep, gnused, coreutils, xset, perlPackages
-, mimiSupport ? false, gawk ? null }:
+, mimiSupport ? false, gawk }:
 
 assert mimiSupport -> gawk != null;
 
diff --git a/pkgs/tools/X11/xloadimage/default.nix b/pkgs/tools/X11/xloadimage/default.nix
index e228c8223f4f..652e698214b6 100644
--- a/pkgs/tools/X11/xloadimage/default.nix
+++ b/pkgs/tools/X11/xloadimage/default.nix
@@ -3,9 +3,9 @@
 , libX11
 , libXt
 
-, libjpeg ? null
-, libpng ? null
-, libtiff ? null
+, libjpeg
+, libpng
+, libtiff
 
 , withJpegSupport ? true
 , withPngSupport ? true
diff --git a/pkgs/tools/archivers/wimlib/default.nix b/pkgs/tools/archivers/wimlib/default.nix
index 4f397b9bf55f..6396734d83a7 100644
--- a/pkgs/tools/archivers/wimlib/default.nix
+++ b/pkgs/tools/archivers/wimlib/default.nix
@@ -1,10 +1,10 @@
 { lib, stdenv, fetchurl, makeWrapper
 , pkg-config, openssl, fuse, libxml2
-, cabextract ? null
-, cdrkit ? null
-, mtools ? null
-, ntfs3g ? null
-, syslinux ? null
+, cabextract
+, cdrkit
+, mtools
+, ntfs3g
+, syslinux
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/tools/backup/bareos/default.nix b/pkgs/tools/backup/bareos/default.nix
index e2ccdb132c9b..6e43d06e27c1 100644
--- a/pkgs/tools/backup/bareos/default.nix
+++ b/pkgs/tools/backup/bareos/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, nettools, gettext, flex
-, readline ? null, openssl ? null, python2 ? null, ncurses ? null, rocksdb
-, sqlite ? null, postgresql ? null, libmysqlclient ? null, zlib ? null, lzo ? null
-, jansson ? null, acl ? null, glusterfs ? null, libceph ? null, libcap ? null
+, readline, openssl, python2, ncurses, rocksdb
+, sqlite, postgresql, libmysqlclient, zlib, lzo
+, jansson, acl, glusterfs, libceph, libcap
 }:
 
 assert sqlite != null || postgresql != null || libmysqlclient != null;
diff --git a/pkgs/tools/backup/bup/default.nix b/pkgs/tools/backup/bup/default.nix
index 3908b4984c4d..f58e0771acf1 100644
--- a/pkgs/tools/backup/bup/default.nix
+++ b/pkgs/tools/backup/bup/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, makeWrapper
 , perl, pandoc, python3Packages, git
-, par2cmdline ? null, par2Support ? true
+, par2cmdline, par2Support ? true
 }:
 
 assert par2Support -> par2cmdline != null;
diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
index c432d47becde..348d61d14933 100644
--- a/pkgs/tools/backup/tsm-client/default.nix
+++ b/pkgs/tools/backup/tsm-client/default.nix
@@ -7,9 +7,9 @@
 , procps
 , zlib
 # optional packages that enable certain features
-, acl ? null  # EXT2/EXT3/XFS ACL support
-, jdk8 ? null  # Java GUI
-, lvm2 ? null  # LVM image backup and restore functions
+, acl  # EXT2/EXT3/XFS ACL support
+, jdk8  # Java GUI
+, lvm2  # LVM image backup and restore functions
 # path to `dsm.sys` configuration files
 , dsmSysCli ? "/etc/tsm-client/cli.dsm.sys"
 , dsmSysApi ? "/etc/tsm-client/api.dsm.sys"
diff --git a/pkgs/tools/compression/xdelta/default.nix b/pkgs/tools/compression/xdelta/default.nix
index ee52f35c9790..f21fff144b51 100644
--- a/pkgs/tools/compression/xdelta/default.nix
+++ b/pkgs/tools/compression/xdelta/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook
-, lzmaSupport ? true, xz ? null
+, lzmaSupport ? true, xz
 }:
 
 assert lzmaSupport -> xz != null;
diff --git a/pkgs/tools/compression/xdelta/unstable.nix b/pkgs/tools/compression/xdelta/unstable.nix
index 03366e5b1ce3..40df867a8c10 100644
--- a/pkgs/tools/compression/xdelta/unstable.nix
+++ b/pkgs/tools/compression/xdelta/unstable.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook
-, lzmaSupport ? true, xz ? null
+, lzmaSupport ? true, xz
 }:
 
 assert lzmaSupport -> xz != null;
diff --git a/pkgs/tools/filesystems/duperemove/default.nix b/pkgs/tools/filesystems/duperemove/default.nix
index bbc346d46f71..64f4c039221e 100644
--- a/pkgs/tools/filesystems/duperemove/default.nix
+++ b/pkgs/tools/filesystems/duperemove/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, libgcrypt
-, pkg-config, glib, linuxHeaders ? stdenv.cc.libc.linuxHeaders, sqlite }:
+, pkg-config, glib, linuxHeaders, sqlite }:
 
 stdenv.mkDerivation rec {
   pname = "duperemove";
diff --git a/pkgs/tools/filesystems/f3/default.nix b/pkgs/tools/filesystems/f3/default.nix
index b9817ecb05c0..969fae4f88f7 100644
--- a/pkgs/tools/filesystems/f3/default.nix
+++ b/pkgs/tools/filesystems/f3/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub
-, parted, systemd ? null
+, parted, systemd
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
index 1d26379c396a..12e7f0053a03 100644
--- a/pkgs/tools/graphics/gmic-qt/default.nix
+++ b/pkgs/tools/graphics/gmic-qt/default.nix
@@ -16,8 +16,8 @@
 , libtiff
 , libpng
 , curl
-, krita ? null
-, gimp ? null
+, krita
+, gimp
 , qtbase
 , qttools
 }:
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index b46fd88ab99d..bc3c4a0b86af 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -2,15 +2,15 @@
 , cairo, gd, libcerf, pango, readline, zlib
 , withTeXLive ? false, texlive
 , withLua ? false, lua
-, libX11 ? null
-, libXt ? null
-, libXpm ? null
-, libXaw ? null
+, libX11
+, libXt
+, libXpm
+, libXaw
 , aquaterm ? false
-, withWxGTK ? false, wxGTK ? null
-, fontconfig ? null
-, gnused ? null
-, coreutils ? null
+, withWxGTK ? false, wxGTK
+, fontconfig
+, gnused
+, coreutils
 , withQt ? false, mkDerivation, qttools, qtbase, qtsvg
 }:
 
diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index a0aea92ea4af..75bb80a61ba1 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -9,7 +9,7 @@
 , vala
 , wrapGAppsHook
 , dbus
-, dconf ? null
+, dconf
 , glib
 , gdk-pixbuf
 , gobject-introspection
@@ -23,12 +23,12 @@
 , unicode-emoji
 , python3
 , json-glib
-, libnotify ? null
+, libnotify
 , enablePython2Library ? false
 , enableUI ? true
 , withWayland ? false
-, libxkbcommon ? null
-, wayland ? null
+, libxkbcommon
+, wayland
 , buildPackages
 , runtimeShell
 , nixosTests
diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
index 1d0ea40e34f4..01596726e385 100644
--- a/pkgs/tools/inputmethods/libinput-gestures/default.nix
+++ b/pkgs/tools/inputmethods/libinput-gestures/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, makeWrapper,
   libinput, wmctrl, python3,
-  coreutils, xdotool ? null,
+  coreutils, xdotool,
   extraUtilsPath ? lib.optional (xdotool != null) xdotool
 }:
 stdenv.mkDerivation rec {
diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
index 9336d5429c12..35574ef7fe69 100644
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -2,20 +2,20 @@
 , autoconf, automake, intltool, libtool, pkg-config, cmake
 , ruby, librsvg
 , ncurses, m17n_lib, m17n_db, expat
-, withAnthy ? true, anthy ? null
+, withAnthy ? true, anthy
 , withGtk ? true
-, withGtk2 ? withGtk, gtk2 ? null
-, withGtk3 ? withGtk, gtk3 ? null
+, withGtk2 ? withGtk, gtk2
+, withGtk3 ? withGtk, gtk3
 , withQt ? true
-, withQt4 ? withQt, qt4 ? null
-, withQt5 ? false, qt5 ? null
-, withLibnotify ? true, libnotify ? null
-, withSqlite ? true, sqlite ? null
-, withNetworking ? true, curl ? null, openssl ? null
-, withFFI ? true, libffi ? null
+, withQt4 ? withQt, qt4
+, withQt5 ? false, qt5
+, withLibnotify ? true, libnotify
+, withSqlite ? true, sqlite
+, withNetworking ? true, curl, openssl
+, withFFI ? true, libffi
 
 # Things that are clearly an overkill to be enabled by default
-, withMisc ? false, libeb ? null
+, withMisc ? false, libeb
 }:
 
 with lib;
diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 0b2b03ba8db9..cac8a346cb0b 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -1,11 +1,11 @@
 { stdenv, lib, buildPackages
-, autoreconfHook, bison, texinfo, fetchurl, perl, xz, libiconv, gmp ? null
-, aclSupport ? stdenv.isLinux, acl ? null
-, attrSupport ? stdenv.isLinux, attr ? null
-, selinuxSupport? false, libselinux ? null, libsepol ? null
+, autoreconfHook, bison, texinfo, fetchurl, perl, xz, libiconv, gmp
+, aclSupport ? stdenv.isLinux, acl
+, attrSupport ? stdenv.isLinux, attr
+, selinuxSupport? false, libselinux, libsepol
 # No openssl in default version, so openssl-induced rebuilds aren't too big.
 # It makes *sum functions significantly faster.
-, minimal ? true, withOpenssl ? !minimal, openssl ? null
+, minimal ? true, withOpenssl ? !minimal, openssl
 , withPrefix ? false
 , singleBinary ? "symlinks" # you can also pass "shebangs" or false
 }:
diff --git a/pkgs/tools/misc/duc/default.nix b/pkgs/tools/misc/duc/default.nix
index b5fe5074d7e5..5dec060e76d8 100644
--- a/pkgs/tools/misc/duc/default.nix
+++ b/pkgs/tools/misc/duc/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config
 , tokyocabinet, ncurses
-, cairo ? null, pango ? null
+, cairo, pango
 , enableCairo ? stdenv.isLinux
 }:
 
diff --git a/pkgs/tools/misc/ffsend/default.nix b/pkgs/tools/misc/ffsend/default.nix
index aea480ac0464..606cc1430f9f 100644
--- a/pkgs/tools/misc/ffsend/default.nix
+++ b/pkgs/tools/misc/ffsend/default.nix
@@ -3,7 +3,7 @@
 , CoreFoundation, CoreServices, Security, AppKit, libiconv
 
 , x11Support ? stdenv.isLinux || stdenv.hostPlatform.isBSD
-, xclip ? null, xsel ? null
+, xclip, xsel
 , preferXsel ? false # if true and xsel is non-null, use it instead of xclip
 }:
 
diff --git a/pkgs/tools/misc/hdf5/1.10.nix b/pkgs/tools/misc/hdf5/1.10.nix
index 4e57a1c8e48a..67c5ae91f097 100644
--- a/pkgs/tools/misc/hdf5/1.10.nix
+++ b/pkgs/tools/misc/hdf5/1.10.nix
@@ -1,7 +1,7 @@
 { lib, stdenv
 , fetchurl
 , removeReferencesTo
-, zlib ? null
+, zlib
 , enableShared ? !stdenv.hostPlatform.isStatic
 , javaSupport ? false
 , jdk
diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 37ebbe630cad..b60995c3440d 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -2,9 +2,9 @@
 , fetchurl
 , removeReferencesTo
 , cpp ? false
-, gfortran ? null
-, zlib ? null
-, szip ? null
+, gfortran
+, zlib
+, szip
 , mpiSupport ? false
 , mpi
 , enableShared ? !stdenv.hostPlatform.isStatic
diff --git a/pkgs/tools/misc/heimdall/default.nix b/pkgs/tools/misc/heimdall/default.nix
index 3dcefa8b2d0f..0bf995ecd18a 100644
--- a/pkgs/tools/misc/heimdall/default.nix
+++ b/pkgs/tools/misc/heimdall/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, mkDerivation, fetchFromGitHub, cmake, zlib, libusb1
-, enableGUI ? false, qtbase ? null
+, enableGUI ? false, qtbase
 }:
 
 let version = "1.4.2"; in
diff --git a/pkgs/tools/misc/ipxe/default.nix b/pkgs/tools/misc/ipxe/default.nix
index 4be0b3d417e4..7793b4b2965d 100644
--- a/pkgs/tools/misc/ipxe/default.nix
+++ b/pkgs/tools/misc/ipxe/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub, perl, cdrkit, xz, openssl, gnu-efi, mtools
-, syslinux ? null
+, syslinux
 , embedScript ? null
 , additionalTargets ? {}
 }:
diff --git a/pkgs/tools/misc/pb_cli/default.nix b/pkgs/tools/misc/pb_cli/default.nix
index 48b819d5bfdd..21b3af6cd88f 100644
--- a/pkgs/tools/misc/pb_cli/default.nix
+++ b/pkgs/tools/misc/pb_cli/default.nix
@@ -1,5 +1,5 @@
 { screenshots ? true, video ? false, clipboard ? true
-, lib, stdenv, jq, curl, fetchFromGitHub, makeWrapper, maim ? null, xclip ? null, capture ? null }:
+, lib, stdenv, jq, curl, fetchFromGitHub, makeWrapper, maim, xclip, capture }:
 
 assert screenshots -> maim != null;
 assert video -> capture != null;
diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index 70a959578555..ebd3a8561dcb 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, ncurses, utmp, pam ? null }:
+{ lib, stdenv, fetchurl, fetchpatch, ncurses, utmp, pam }:
 
 stdenv.mkDerivation rec {
   pname = "screen";
diff --git a/pkgs/tools/misc/xxv/default.nix b/pkgs/tools/misc/xxv/default.nix
index 99a8193c6ca7..f7fc96982354 100644
--- a/pkgs/tools/misc/xxv/default.nix
+++ b/pkgs/tools/misc/xxv/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchFromGitHub, rustPlatform
-, ncurses ? null
-, darwin ? null }:
+, ncurses
+, darwin }:
 
 let useNcurses = !stdenv.hostPlatform.isWindows; in
 
diff --git a/pkgs/tools/networking/connman/connman.nix b/pkgs/tools/networking/connman/connman.nix
index 3ec9bce0b4c7..61051e09b5dd 100644
--- a/pkgs/tools/networking/connman/connman.nix
+++ b/pkgs/tools/networking/connman/connman.nix
@@ -10,21 +10,21 @@
 , readline
 # configureable options
 , firewallType ? "iptables" # or "nftables"
-, iptables ? null
-, libnftnl ? null # for nftables
+, iptables
+, libnftnl # for nftables
 , dnsType ? "internal" # or "systemd-resolved"
 # optional features which are turned *on* by default
 , enableOpenconnect ? true
-, openconnect ? null
+, openconnect
 , enableOpenvpn ? true
-, openvpn ? null
+, openvpn
 , enableVpnc ? true
-, vpnc ? true
+, vpnc
 , enablePolkit ? true
-, polkit ? null
+, polkit
 , enablePptp ? true
-, pptp ? null
-, ppp ? null
+, pptp
+, ppp
 , enableLoopback ? true
 , enableEthernet ? true
 , enableWireguard ? true
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 984a6ecaaef8..de9687d7c8b0 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -1,12 +1,12 @@
 { stdenv, lib, fetchurl, pkg-config, perl
 , http2Support ? true, nghttp2
-, idnSupport ? false, libidn ? null
-, ldapSupport ? false, openldap ? null
-, zlibSupport ? true, zlib ? null
-, sslSupport ? zlibSupport, openssl ? null
-, gnutlsSupport ? false, gnutls ? null
-, wolfsslSupport ? false, wolfssl ? null
-, scpSupport ? zlibSupport && !stdenv.isSunOS && !stdenv.isCygwin, libssh2 ? null
+, idnSupport ? false, libidn
+, ldapSupport ? false, openldap
+, zlibSupport ? true, zlib
+, sslSupport ? zlibSupport, openssl
+, gnutlsSupport ? false, gnutls
+, wolfsslSupport ? false, wolfssl
+, scpSupport ? zlibSupport && !stdenv.isSunOS && !stdenv.isCygwin, libssh2
 , gssSupport ? with stdenv.hostPlatform; !(
     !isWindows &&
     # a very sad story re static: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=439039
@@ -15,9 +15,9 @@
     # fixed in mig, but losing gss support on cross compilation to darwin is
     # not worth the effort.
     !(isDarwin && (stdenv.buildPlatform != stdenv.hostPlatform))
-  ), libkrb5 ? null
-, c-aresSupport ? false, c-ares ? null
-, brotliSupport ? false, brotli ? null
+  ), libkrb5
+, c-aresSupport ? false, c-ares
+, brotliSupport ? false, brotli
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
diff --git a/pkgs/tools/networking/dhcp/default.nix b/pkgs/tools/networking/dhcp/default.nix
index 2a722d17c01f..a2342c988877 100644
--- a/pkgs/tools/networking/dhcp/default.nix
+++ b/pkgs/tools/networking/dhcp/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, perl, file, nettools, iputils, iproute2, makeWrapper
-, coreutils, gnused, openldap ? null
+, coreutils, gnused, openldap
 , buildPackages, lib
 }:
 
diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
index bb79ad956a67..94d5cd6b5f7a 100644
--- a/pkgs/tools/networking/haproxy/default.nix
+++ b/pkgs/tools/networking/haproxy/default.nix
@@ -3,7 +3,7 @@
 , withPrometheusExporter ? true
 , stdenv, lib, fetchurl, nixosTests
 , openssl, zlib
-, lua5_3 ? null, pcre ? null, systemd ? null
+, lua5_3, pcre, systemd
 }:
 
 assert useLua -> lua5_3 != null;
diff --git a/pkgs/tools/networking/httping/default.nix b/pkgs/tools/networking/httping/default.nix
index 7389c78ef8db..500069191852 100644
--- a/pkgs/tools/networking/httping/default.nix
+++ b/pkgs/tools/networking/httping/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, gettext, libintl, ncurses, openssl
-, fftw ? null }:
+, fftw }:
 
 stdenv.mkDerivation rec {
   pname = "httping";
diff --git a/pkgs/tools/networking/i2pd/default.nix b/pkgs/tools/networking/i2pd/default.nix
index 48ebf33c41bf..b0614a22708f 100644
--- a/pkgs/tools/networking/i2pd/default.nix
+++ b/pkgs/tools/networking/i2pd/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub
 , boost, zlib, openssl
-, upnpSupport ? true, miniupnpc ? null
+, upnpSupport ? true, miniupnpc
 , aesniSupport ? stdenv.hostPlatform.aesSupport
 , avxSupport   ? stdenv.hostPlatform.avxSupport
 }:
diff --git a/pkgs/tools/networking/ipv6calc/default.nix b/pkgs/tools/networking/ipv6calc/default.nix
index 158a979fb40c..589ba85e9973 100644
--- a/pkgs/tools/networking/ipv6calc/default.nix
+++ b/pkgs/tools/networking/ipv6calc/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, getopt, ip2location-c, openssl, perl
-, libmaxminddb ? null, geolite-legacy ? null }:
+, libmaxminddb, geolite-legacy }:
 
 stdenv.mkDerivation rec {
   pname = "ipv6calc";
diff --git a/pkgs/tools/networking/ntp/default.nix b/pkgs/tools/networking/ntp/default.nix
index 8c62e3b0d646..4f3298dc433c 100644
--- a/pkgs/tools/networking/ntp/default.nix
+++ b/pkgs/tools/networking/ntp/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, openssl, perl, libcap ? null, libseccomp ? null, pps-tools }:
+{ stdenv, lib, fetchurl, openssl, perl, libcap, libseccomp, pps-tools }:
 
 assert stdenv.isLinux -> libcap != null;
 assert stdenv.isLinux -> libseccomp != null;
diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
index 0e1da29320f0..e57513a60f58 100644
--- a/pkgs/tools/networking/openconnect/default.nix
+++ b/pkgs/tools/networking/openconnect/default.nix
@@ -2,8 +2,8 @@
 , stdenv
 , fetchurl
 , pkg-config
-, openssl ? null
-, gnutls ? null
+, openssl
+, gnutls
 , gmp
 , libxml2
 , stoken
diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
index e02782cccbfd..2bb2fa9f819f 100644
--- a/pkgs/tools/networking/openfortivpn/default.nix
+++ b/pkgs/tools/networking/openfortivpn/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchFromGitHub, autoreconfHook, pkg-config
 , openssl, ppp
-, systemd ? null }:
+, systemd }:
 
 let
   withSystemd = stdenv.isLinux && !(systemd == null);
diff --git a/pkgs/tools/networking/pmacct/default.nix b/pkgs/tools/networking/pmacct/default.nix
index 9cb8c0b88f73..ac5eba9c6122 100644
--- a/pkgs/tools/networking/pmacct/default.nix
+++ b/pkgs/tools/networking/pmacct/default.nix
@@ -6,12 +6,12 @@
 , libpcap
 
 # Optional Dependencies
-, zlib ? null
-, withJansson ? true, jansson ? null
-, withNflog ? true, libnetfilter_log ? null
-, withSQLite ? true, sqlite ? null
-, withPgSQL ? true, postgresql ? null
-, withMysql ? true, libmysqlclient ? null }:
+, zlib
+, withJansson ? true, jansson
+, withNflog ? true, libnetfilter_log
+, withSQLite ? true, sqlite
+, withPgSQL ? true, postgresql
+, withMysql ? true, libmysqlclient }:
 
 assert withJansson -> jansson != null;
 assert withNflog -> libnetfilter_log != null;
diff --git a/pkgs/tools/networking/sipsak/default.nix b/pkgs/tools/networking/sipsak/default.nix
index 556204972860..47a9b40e0d96 100644
--- a/pkgs/tools/networking/sipsak/default.nix
+++ b/pkgs/tools/networking/sipsak/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, autoreconfHook, c-ares, openssl ? null }:
+{ lib, stdenv, fetchurl, autoreconfHook, c-ares, openssl }:
 
 stdenv.mkDerivation rec {
   pname = "sipsak";
diff --git a/pkgs/tools/networking/ssmtp/default.nix b/pkgs/tools/networking/ssmtp/default.nix
index 6957d43e7913..b0955b5b937f 100644
--- a/pkgs/tools/networking/ssmtp/default.nix
+++ b/pkgs/tools/networking/ssmtp/default.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, fetchurl, tlsSupport ? true, openssl ? null}:
+{lib, stdenv, fetchurl, tlsSupport ? true, openssl}:
 
 assert tlsSupport -> openssl != null;
 
diff --git a/pkgs/tools/networking/toxvpn/default.nix b/pkgs/tools/networking/toxvpn/default.nix
index c433d7d0a668..84509c7f0fcf 100644
--- a/pkgs/tools/networking/toxvpn/default.nix
+++ b/pkgs/tools/networking/toxvpn/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake, nlohmann_json,
   libtoxcore, libsodium, libcap, zeromq,
-  systemd ? null }:
+  systemd }:
 
 with lib;
 
diff --git a/pkgs/tools/networking/uget/default.nix b/pkgs/tools/networking/uget/default.nix
index 2bece5e30dd7..ca3059c4ece5 100644
--- a/pkgs/tools/networking/uget/default.nix
+++ b/pkgs/tools/networking/uget/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, intltool, openssl, curl, libnotify,
-  libappindicator-gtk3, gst_all_1, gtk3, dconf, wrapGAppsHook, aria2 ? null
+  libappindicator-gtk3, gst_all_1, gtk3, dconf, wrapGAppsHook, aria2
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index a0c774fb7341..e861dc9a3c57 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -18,7 +18,7 @@
   # For the daemon use-case, that needs to notify systemd, use `unbound-with-systemd`.
   #
 , withSystemd ? false
-, systemd ? null
+, systemd
   # optionally support DNS-over-HTTPS as a server
 , withDoH ? false
 , libnghttp2
diff --git a/pkgs/tools/networking/wget/default.nix b/pkgs/tools/networking/wget/default.nix
index efdd16e630bc..65e401f64989 100644
--- a/pkgs/tools/networking/wget/default.nix
+++ b/pkgs/tools/networking/wget/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchurl, gettext, pkg-config, perlPackages
 , libidn2, zlib, pcre, libuuid, libiconv, libintl
 , python3, lzip
-, libpsl ? null
-, openssl ? null }:
+, libpsl
+, openssl }:
 
 stdenv.mkDerivation rec {
   pname = "wget";
diff --git a/pkgs/tools/package-management/disnix/dysnomia/default.nix b/pkgs/tools/package-management/disnix/dysnomia/default.nix
index d75683a87445..160a7641b648 100644
--- a/pkgs/tools/package-management/disnix/dysnomia/default.nix
+++ b/pkgs/tools/package-management/disnix/dysnomia/default.nix
@@ -1,9 +1,9 @@
 { lib, stdenv, fetchurl, netcat
 
 # Optional packages
-, systemd ? null, ejabberd ? null, mysql ? null, postgresql ? null, subversion ? null
-, mongodb ? null, mongodb-tools ? null, influxdb ? null, supervisor ? null, docker ? null
-, nginx ? null, s6-rc ? null, xinetd ? null
+, systemd, ejabberd, mariadb, postgresql, subversion
+, mongodb, mongodb-tools, influxdb, supervisor, docker
+, nginx, s6-rc, xinetd
 
 # Configuration flags
 , enableApacheWebApplication ? false
@@ -26,7 +26,7 @@
 , getopt
 }:
 
-assert enableMySQLDatabase -> mysql != null;
+assert enableMySQLDatabase -> mariadb != null;
 assert enablePostgreSQLDatabase -> postgresql != null;
 assert enableSubversionRepository -> subversion != null;
 assert enableEjabberdDump -> ejabberd != null;
@@ -67,7 +67,7 @@ stdenv.mkDerivation {
   buildInputs = [ getopt netcat ]
     ++ lib.optional stdenv.isLinux systemd
     ++ lib.optional enableEjabberdDump ejabberd
-    ++ lib.optional enableMySQLDatabase mysql.out
+    ++ lib.optional enableMySQLDatabase mariadb.out
     ++ lib.optional enablePostgreSQLDatabase postgresql
     ++ lib.optional enableSubversionRepository subversion
     ++ lib.optionals enableMongoDatabase [ mongodb mongodb-tools ]
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index e60cf5804261..39924dda911e 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -9,7 +9,7 @@
 let
 
 common =
-  { lib, stdenv, perl, curl, bzip2, sqlite, openssl ? null, xz
+  { lib, stdenv, perl, curl, bzip2, sqlite, openssl, xz
   , bash, coreutils, util-linuxMinimal, gzip, gnutar
   , pkg-config, boehmgc, libsodium, brotli, boost, editline, nlohmann_json
   , autoreconfHook, autoconf-archive, bison, flex
diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
index 1030ce3e7910..4c1a3448dd87 100644
--- a/pkgs/tools/security/gnupg/22.nix
+++ b/pkgs/tools/security/gnupg/22.nix
@@ -4,9 +4,8 @@
 # Each of the dependencies below are optional.
 # Gnupg can be built without them at the cost of reduced functionality.
 , guiSupport ? true, enableMinimal ? false
-, adns ? null , bzip2 ? null , gnutls ? null , libusb1 ? null , openldap ? null
-, pcsclite ? null , pinentry ? null , readline ? null , sqlite ? null , zlib ?
-null
+, adns, bzip2, gnutls, libusb1, openldap
+, pcsclite, pinentry, readline, sqlite, zlib
 }:
 
 with lib;
diff --git a/pkgs/tools/security/krunner-pass/default.nix b/pkgs/tools/security/krunner-pass/default.nix
index 7904235b86a4..1f282f243424 100644
--- a/pkgs/tools/security/krunner-pass/default.nix
+++ b/pkgs/tools/security/krunner-pass/default.nix
@@ -1,6 +1,6 @@
 { mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, extra-cmake-modules
 , kauth, krunner
-, pass, pass-otp ? null }:
+, pass }:
 
 mkDerivation rec {
   pname = "krunner-pass";
@@ -15,7 +15,7 @@ mkDerivation rec {
 
   buildInputs  = [
     kauth krunner
-    pass pass-otp
+    pass
   ];
 
   nativeBuildInputs = [ cmake extra-cmake-modules ];
diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
index 531eb6eae4a5..84f2a441bd3d 100644
--- a/pkgs/tools/security/nmap/default.nix
+++ b/pkgs/tools/security/nmap/default.nix
@@ -1,10 +1,10 @@
 { lib, stdenv, fetchurl, fetchpatch, libpcap, pkg-config, openssl, lua5_3
 , pcre, liblinear, libssh2
 , graphicalSupport ? false
-, libX11 ? null
-, gtk2 ? null
-, python2 ? null
-, makeWrapper ? null
+, libX11
+, gtk2
+, python2
+, makeWrapper
 , withLua ? true
 }:
 
diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index 7468b5dcc8d3..8857c97af717 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -2,10 +2,10 @@
 , coreutils, findutils, gnugrep, gnused, getopt, git, tree, gnupg, openssl
 , which, procps , qrencode , makeWrapper, pass, symlinkJoin
 
-, xclip ? null, xdotool ? null, dmenu ? null
+, xclip, xdotool, dmenu
 , x11Support ? !stdenv.isDarwin , dmenuSupport ? (x11Support || waylandSupport)
-, waylandSupport ? false, wl-clipboard ? null
-, ydotool ? null, dmenu-wayland ? null
+, waylandSupport ? false, wl-clipboard
+, ydotool, dmenu-wayland
 
 # For backwards-compatibility
 , tombPluginSupport ? false
diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index 909bbbaed162..431be1b956e9 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -1,7 +1,7 @@
 { fetchurl, mkDerivation, fetchpatch, stdenv, lib, pkg-config, autoreconfHook, wrapGAppsHook
 , libgpgerror, libassuan, qtbase, wrapQtAppsHook
 , ncurses, gtk2, gcr
-, libcap ? null, libsecret ? null
+, libcap, libsecret
 , enabledFlavors ? [ "curses" "tty" "gtk2" "qt" "emacs" ] ++ lib.optionals stdenv.isLinux [ "gnome3" ]
 }:
 
diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
index 76aea2bbd514..d8b7853987c6 100644
--- a/pkgs/tools/security/rng-tools/default.nix
+++ b/pkgs/tools/security/rng-tools/default.nix
@@ -3,11 +3,11 @@
 , argp-standalone
   # WARNING: DO NOT USE BEACON GENERATED VALUES AS SECRET CRYPTOGRAPHIC KEYS
   # https://www.nist.gov/programs-projects/nist-randomness-beacon
-, curl ? null, libxml2 ? null, openssl ? null, withNistBeacon ? false
+, curl, libxml2, openssl, withNistBeacon ? false
   # Systems that support RDRAND but not AES-NI require libgcrypt to use RDRAND as an entropy source
-, libgcrypt ? null, withGcrypt ? true
-, jitterentropy ? null, withJitterEntropy ? true
-, libp11 ? null, opensc ? null, withPkcs11 ? true
+, libgcrypt, withGcrypt ? true
+, jitterentropy, withJitterEntropy ? true
+, libp11, opensc, withPkcs11 ? true
 }:
 
 with lib;
diff --git a/pkgs/tools/security/tpm2-tools/default.nix b/pkgs/tools/security/tpm2-tools/default.nix
index 52964b620ddf..927e1054c460 100644
--- a/pkgs/tools/security/tpm2-tools/default.nix
+++ b/pkgs/tools/security/tpm2-tools/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, lib
 , pandoc, pkg-config, makeWrapper, curl, openssl, tpm2-tss, libuuid
-, abrmdSupport ? true, tpm2-abrmd ? null }:
+, abrmdSupport ? true, tpm2-abrmd }:
 
 stdenv.mkDerivation rec {
   pname = "tpm2-tools";
diff --git a/pkgs/tools/system/hardinfo/default.nix b/pkgs/tools/system/hardinfo/default.nix
index 15c8cbd12f06..49d68d178206 100644
--- a/pkgs/tools/system/hardinfo/default.nix
+++ b/pkgs/tools/system/hardinfo/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, which, pkg-config, gtk2, pcre, glib, libxml2
-, libsoup ? null
+, libsoup
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/tools/system/logrotate/default.nix b/pkgs/tools/system/logrotate/default.nix
index 3d5dac7faa8c..12892392ea71 100644
--- a/pkgs/tools/system/logrotate/default.nix
+++ b/pkgs/tools/system/logrotate/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, gzip, popt, autoreconfHook
-, mailutils ? null
+, mailutils
 , aclSupport ? true, acl
 }:
 
diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index 78db6e2037ee..8643a7f0718b 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -1,12 +1,12 @@
 { lib, stdenv, fetchFromGitHub, which
-, darwin ? null
-, xorgproto ? null
+, darwin
+, xorgproto
 , libX11
-, libXext ? null
-, libXt ? null
-, fontconfig ? null
-, freetype ? null
-, perl ? null  # For building web manuals
+, libXext
+, libXt
+, fontconfig
+, freetype
+, perl  # For building web manuals
 }:
 
 stdenv.mkDerivation {
diff --git a/pkgs/tools/system/rsyslog/default.nix b/pkgs/tools/system/rsyslog/default.nix
index 7fc11d49d7c0..fd6cb6d7a4de 100644
--- a/pkgs/tools/system/rsyslog/default.nix
+++ b/pkgs/tools/system/rsyslog/default.nix
@@ -1,11 +1,11 @@
 { lib, stdenv, fetchurl, pkg-config, autoreconfHook, libestr, json_c, zlib, pythonPackages, fastJson
-, libkrb5 ? null, systemd ? null, jemalloc ? null, libmysqlclient ? null, postgresql ? null
-, libdbi ? null, net-snmp ? null, libuuid ? null, curl ? null, gnutls ? null
-, libgcrypt ? null, liblognorm ? null, openssl ? null, librelp ? null, libksi ? null
-, liblogging ? null, libnet ? null, hadoop ? null, rdkafka ? null
-, libmongo-client ? null, czmq ? null, rabbitmq-c ? null, hiredis ? null, mongoc ? null
-, libmaxminddb ? null
-, nixosTests ? null
+, libkrb5, systemd, jemalloc, libmysqlclient, postgresql
+, libdbi, net-snmp, libuuid, curl, gnutls
+, libgcrypt, liblognorm, openssl, librelp, libksi
+, liblogging, libnet, hadoop, rdkafka
+, libmongo-client, czmq, rabbitmq-c, hiredis, mongoc
+, libmaxminddb
+, nixosTests
 }:
 
 with lib;
diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
index 10cbed470689..bcc23ebab6be 100644
--- a/pkgs/tools/system/testdisk/default.nix
+++ b/pkgs/tools/system/testdisk/default.nix
@@ -7,9 +7,9 @@
 , libjpeg
 , zlib
 , libewf
-, enableNtfs ? !stdenv.isDarwin, ntfs3g ? null
-, enableExtFs ? !stdenv.isDarwin, e2fsprogs ? null
-, enableQt ? false, qtbase ? null, qttools ? null, qwt ? null
+, enableNtfs ? !stdenv.isDarwin, ntfs3g
+, enableExtFs ? !stdenv.isDarwin, e2fsprogs
+, enableQt ? false, qtbase, qttools, qwt
 }:
 
 assert enableNtfs -> ntfs3g != null;
diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
index d95e7ae399db..d98ecff6414f 100644
--- a/pkgs/tools/text/diffutils/default.nix
+++ b/pkgs/tools/text/diffutils/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, xz, coreutils ? null }:
+{ lib, stdenv, fetchurl, xz, coreutils }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
 # cannot use fetchpatch! All mutable patches (generated by GitHub or
diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index b7eb00ee5944..9b5d7a7d03cd 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -9,7 +9,7 @@
     || stdenv.isSunOS  # XXX: `_backsmalls1' fails, locale stuff?
     || stdenv.isFreeBSD
 */
-, doCheck ? (interactive && stdenv.isLinux), glibcLocales ? null
+, doCheck ? (interactive && stdenv.isLinux), glibcLocales
 , locale ? null
 }:
 
diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
index ce3b142fbc57..fb344baf06f1 100644
--- a/pkgs/tools/typesetting/asciidoc/default.nix
+++ b/pkgs/tools/typesetting/asciidoc/default.nix
@@ -1,39 +1,39 @@
 { fetchurl, lib, stdenv, python3
 , fetchFromGitHub, autoreconfHook
 , enableStandardFeatures ? false
-, sourceHighlight ? null
-, highlight ? null
-, pygments ? null
-, graphviz ? null
-, texlive ? null
-, dblatexFull ? null
-, libxslt ? null
-, w3m ? null
-, lynx ? null
-, imagemagick ? null
-, lilypond ? null
-, libxml2 ? null
-, docbook_xml_dtd_45 ? null
-, docbook_xsl_ns ? null
-, docbook_xsl ? null
-, fop ? null
+, sourceHighlight
+, highlight
+, pygments
+, graphviz
+, texlive
+, dblatexFull
+, libxslt
+, w3m
+, lynx
+, imagemagick
+, lilypond
+, libxml2
+, docbook_xml_dtd_45
+, docbook_xsl_ns
+, docbook_xsl
+, fop
 # TODO: Package this:
 #, epubcheck ? null
-, gnused ? null
-, coreutils ? null
+, gnused
+, coreutils
 
 # if true, enable all the below filters and backends
 , enableExtraPlugins ? false
 
 # unzip is needed to extract filter and backend plugins
-, unzip ? null
+, unzip
 # filters
-, enableDitaaFilter ? false, jre ? null
-, enableMscgenFilter ? false, mscgen ? null
-, enableDiagFilter ? false, blockdiag ? null, seqdiag ? null, actdiag ? null, nwdiag ? null
-, enableQrcodeFilter ? false, qrencode ? null
-, enableMatplotlibFilter ? false, matplotlib ? null, numpy ? null
-, enableAafigureFilter ? false, aafigure ? null, recursivePthLoader ? null
+, enableDitaaFilter ? false, jre
+, enableMscgenFilter ? false, mscgen
+, enableDiagFilter ? false, blockdiag, seqdiag, actdiag, nwdiag
+, enableQrcodeFilter ? false, qrencode
+, enableMatplotlibFilter ? false, matplotlib, numpy
+, enableAafigureFilter ? false, aafigure, recursivePthLoader
 # backends
 , enableDeckjsBackend ? false
 , enableOdfBackend ? false
diff --git a/pkgs/tools/typesetting/tex/dblatex/default.nix b/pkgs/tools/typesetting/tex/dblatex/default.nix
index dbd4fed1474d..f87b416a7fe4 100644
--- a/pkgs/tools/typesetting/tex/dblatex/default.nix
+++ b/pkgs/tools/typesetting/tex/dblatex/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, python3, libxslt, texlive
-, enableAllFeatures ? false, imagemagick ? null, transfig ? null, inkscape ? null, fontconfig ? null, ghostscript ? null
+, enableAllFeatures ? false, imagemagick, transfig, inkscape, fontconfig, ghostscript
 
 , tex ? texlive.combine { # satisfy all packages that ./configure mentions
     inherit (texlive) scheme-basic epstopdf anysize appendix changebar
diff --git a/pkgs/tools/video/rtmpdump/default.nix b/pkgs/tools/video/rtmpdump/default.nix
index 3f71f8abc5ab..6324ed86fc77 100644
--- a/pkgs/tools/video/rtmpdump/default.nix
+++ b/pkgs/tools/video/rtmpdump/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchgit, fetchpatch, zlib
-, gnutlsSupport ? false, gnutls ? null, nettle ? null
-, opensslSupport ? true, openssl ? null
+, gnutlsSupport ? false, gnutls, nettle
+, opensslSupport ? true, openssl
 }:
 
 # Must have an ssl library enabled
diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
index cc4af17b47d0..a3e49283784c 100644
--- a/pkgs/tools/virtualization/ovftool/default.nix
+++ b/pkgs/tools/virtualization/ovftool/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, system ? builtins.currentSystem, ovftoolBundles ? {}
+{ lib, stdenv, system, ovftoolBundles ? {}
 , requireFile, buildFHSUserEnv, patchelf, autoPatchelfHook, makeWrapper, nix, unzip
 , glibc, c-ares, openssl_1_0_2, curl, expat, icu60, xercesc, zlib
 }:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc7cf1366152..c5366e936245 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3418,7 +3418,7 @@ in
   arpoison = callPackage ../tools/networking/arpoison { };
 
   asciidoc = callPackage ../tools/typesetting/asciidoc {
-    inherit (python3.pkgs) matplotlib numpy aafigure recursivePthLoader;
+    inherit (python3.pkgs) matplotlib numpy aafigure recursivePthLoader pygments;
     enableStandardFeatures = false;
   };
 
@@ -12737,7 +12737,7 @@ in
     python = python3;
   };
   poetry2nix = callPackage ../development/tools/poetry2nix/poetry2nix {
-    inherit pkgs lib;
+    inherit pkgs lib poetry;
   };
 
   pipenv = callPackage ../development/tools/pipenv {};
