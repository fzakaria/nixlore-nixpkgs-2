From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:38:27 +0000
Message-ID: <108022.c752877356@nixpkgs.nixlore.dev>
In-Reply-To: <108022@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#issuecomment-752877356
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know of situations where you _do_ want `cmake` to be in `buildInputs`?

Pending packages that trip up the regex:

ag -l "buildInputs.*cmake" -f pkgs
```
pkgs/applications/video/kodi/plugins.nix
pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-vk-plugin/default.nix
pkgs/applications/audio/sorcer/default.nix
pkgs/applications/audio/artyFX/default.nix
pkgs/applications/audio/eq10q/default.nix
pkgs/applications/audio/game-music-emu/default.nix
pkgs/applications/audio/ympd/default.nix
pkgs/applications/misc/sqliteman/default.nix
pkgs/applications/misc/dfilemanager/default.nix
pkgs/applications/misc/kiwix/default.nix
pkgs/applications/misc/opencpn/default.nix
pkgs/applications/misc/posterazor/default.nix
pkgs/applications/misc/keepassx/2.0.nix
pkgs/applications/graphics/pbrt/default.nix
pkgs/applications/graphics/screencloud/default.nix
pkgs/applications/graphics/autopanosiftc/default.nix
pkgs/applications/graphics/smartdeblur/default.nix
pkgs/applications/graphics/scantailor/default.nix
pkgs/applications/graphics/freepv/default.nix
pkgs/applications/version-management/sit/default.nix
pkgs/applications/science/biology/cmtk/default.nix
pkgs/applications/science/biology/somatic-sniper/default.nix
pkgs/applications/science/robotics/yarp/default.nix
pkgs/applications/science/logic/monosat/default.nix
pkgs/applications/science/logic/mcrl2/default.nix
pkgs/applications/science/logic/lean2/default.nix
pkgs/applications/science/logic/avy/default.nix
pkgs/applications/science/electronics/qucs/default.nix
pkgs/applications/science/electronics/qfsm/default.nix
pkgs/applications/science/misc/root/5.nix
pkgs/applications/science/misc/openmodelica/default.nix
pkgs/applications/science/misc/vite/default.nix
pkgs/applications/editors/bonzomatic/default.nix
pkgs/applications/editors/emacs-modes/melpa-packages.nix
pkgs/applications/office/tagainijisho/default.nix
pkgs/development/python-modules/ovito/default.nix
pkgs/development/ocaml-modules/llvm/default.nix
pkgs/development/tools/build-managers/arpa2cm/default.nix
pkgs/development/tools/xcbuild/default.nix
pkgs/development/tools/minizinc/default.nix
pkgs/development/tools/solarus-quest-editor/default.nix
pkgs/development/tools/misc/automoc4/default.nix
pkgs/development/tools/misc/xc3sprog/default.nix
pkgs/development/tools/analysis/ikos/default.nix
pkgs/development/tools/msgpack-tools/default.nix
pkgs/development/tools/rucksack/default.nix
pkgs/development/interpreters/proglodyte-wasm/default.nix
pkgs/development/interpreters/self/default.nix
pkgs/development/interpreters/falcon/default.nix
pkgs/development/ruby-modules/gem-config/default.nix
pkgs/development/libraries/assimp/default.nix
pkgs/development/libraries/qjson/default.nix
pkgs/development/libraries/libtcod/default.nix
pkgs/development/libraries/ctpp2/default.nix
pkgs/development/libraries/libsnark/default.nix
pkgs/development/libraries/csfml/default.nix
pkgs/development/libraries/mygui/default.nix
pkgs/development/libraries/lucene++/default.nix
pkgs/development/libraries/kf5gpgmepp/default.nix
pkgs/development/libraries/curlcpp/default.nix
pkgs/development/libraries/PlistCpp/default.nix
pkgs/development/libraries/cpp-ipfs-api/default.nix
pkgs/development/libraries/libdynd/default.nix
pkgs/development/libraries/ptex/default.nix
pkgs/development/libraries/cpp-netlib/default.nix
pkgs/development/libraries/properties-cpp/default.nix
pkgs/development/libraries/glbinding/default.nix
pkgs/development/libraries/libbladeRF/default.nix
pkgs/development/libraries/freeglut/default.nix
pkgs/development/libraries/liquidfun/default.nix
pkgs/development/libraries/rnnoise-plugin/default.nix
pkgs/development/libraries/libresample/default.nix
pkgs/development/libraries/libLAS/default.nix
pkgs/development/libraries/audio/libgme/default.nix
pkgs/development/libraries/audio/jamomacore/default.nix
pkgs/development/libraries/nanoflann/default.nix
pkgs/development/libraries/grib-api/default.nix
pkgs/development/libraries/flann/default.nix
pkgs/development/libraries/alure/default.nix
pkgs/development/libraries/embree/2.x.nix
pkgs/development/libraries/qimageblitz/default.nix
pkgs/development/libraries/cegui/default.nix
pkgs/development/libraries/unittest-cpp/default.nix
pkgs/development/libraries/liblaxjson/default.nix
pkgs/development/libraries/libjreen/default.nix
pkgs/development/libraries/gdcm/default.nix
pkgs/development/libraries/vxl/default.nix
pkgs/development/libraries/libharu/default.nix
pkgs/development/libraries/opentracing-cpp/default.nix
pkgs/development/libraries/cppdb/default.nix
pkgs/development/libraries/google-cloud-cpp/default.nix
pkgs/development/libraries/grantlee/default.nix
pkgs/development/libraries/libuecc/default.nix
pkgs/development/libraries/rabbitmq-c/default.nix
pkgs/development/libraries/portmidi/default.nix
pkgs/development/libraries/science/robotics/ispike/default.nix
pkgs/development/libraries/science/math/superlu/default.nix
pkgs/development/libraries/science/math/metis/default.nix
pkgs/development/libraries/science/math/parmetis/default.nix
pkgs/development/libraries/vigra/default.nix
pkgs/development/libraries/grpc/default.nix
pkgs/development/libraries/cppcms/default.nix
pkgs/development/libraries/libebur128/default.nix
pkgs/development/libraries/libjson-rpc-cpp/default.nix
pkgs/development/libraries/NSPlist/default.nix
pkgs/development/libraries/nss_wrapper/default.nix
pkgs/development/libraries/opencollada/default.nix
pkgs/development/libraries/vrpn/default.nix
pkgs/development/libraries/libmusicbrainz/default.nix
pkgs/development/libraries/libmusicbrainz/5.x.nix
pkgs/development/libraries/libnabo/default.nix
pkgs/development/libraries/libbluedevil/default.nix
pkgs/development/libraries/libgroove/default.nix
pkgs/development/compilers/dale/default.nix
pkgs/development/compilers/seexpr/default.nix
pkgs/development/compilers/mono/llvm.nix
pkgs/development/compilers/ponyc/default.nix
pkgs/os-specific/darwin/swift-corelibs/libdispatch.nix
pkgs/os-specific/darwin/darling/default.nix
pkgs/misc/my-env/default.nix
pkgs/misc/screensavers/xss-lock/default.nix
pkgs/misc/emulators/hatari/default.nix
pkgs/data/misc/shared-desktop-ontologies/default.nix
pkgs/tools/filesystems/irods/common.nix
pkgs/tools/filesystems/unionfs-fuse/default.nix
pkgs/tools/compression/lzham/default.nix
pkgs/tools/admin/tightvnc/default.nix
pkgs/tools/audio/acoustid-fingerprinter/default.nix
pkgs/tools/misc/wv2/default.nix
pkgs/tools/misc/aspcud/default.nix
pkgs/tools/security/haka/default.nix
pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
pkgs/tools/inputmethods/fcitx-engines/fcitx-table-other/default.nix
pkgs/tools/inputmethods/fcitx-engines/fcitx-hangul/default.nix
pkgs/tools/inputmethods/fcitx-engines/fcitx-unikey/default.nix
pkgs/tools/inputmethods/fcitx-engines/fcitx-table-extra/default.nix
pkgs/tools/inputmethods/fcitx-engines/fcitx-libpinyin/default.nix
pkgs/tools/inputmethods/fcitx-engines/fcitx-cloudpinyin/default.nix
pkgs/tools/inputmethods/fcitx-engines/fcitx-chewing/default.nix
pkgs/tools/inputmethods/fcitx-engines/fcitx-rime/default.nix
pkgs/tools/inputmethods/fcitx-engines/fcitx-anthy/default.nix
pkgs/tools/inputmethods/fcitx-engines/fcitx-m17n/default.nix
pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
pkgs/tools/cd-dvd/vobsub2srt/default.nix
pkgs/tools/cd-dvd/cdrkit/default.nix
pkgs/servers/rippled/default.nix
pkgs/servers/uhub/default.nix
pkgs/servers/sql/percona/5.6.x.nix
```
