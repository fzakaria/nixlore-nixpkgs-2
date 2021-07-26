From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre 5.17 broken on master (47787b2)
Date: Mon, 26 Jul 2021 06:49:58 +0000
Message-ID: <131549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131549
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The calibre derivation fails to build on master (47787b2)

### Steps To Reproduce
Steps to reproduce the behavior:
1. using flakes on my nixos I do `nix run nixpkgs#calibre`
2. as calibre is not yet build on hydra it has to compile locally
3. it fails, see log below

### Expected behavior
compile or download calibre an run it

### Screenshots
`nix log /nix/store/yr3aa75ncgmcbmacwl2b28l04k1gr29p-calibre-5.17.0.drv`
<pre>
@nix { "action": "setPhase", "phase": "qmakePrePhase" }
qmakePrePhase
@nix { "action": "setPhase", "phase": "qtPreHook" }
qtPreHook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/qkps06f9m4p4sv5ifyxql689y05mfm0q-calibre-5.17.0.tar.xz
source root is calibre-5.17.0
setting SOURCE_DATE_EPOCH to timestamp 1619749713 of file calibre-5.17.0/man-pages/vi/man1/web2disk.1
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/1442hsfaj6iw5s08h13w6s1v6zazn07s-disable_plugins.patch
patching file src/calibre/gui2/actions/preferences.py
Hunk #1 succeeded at 30 with fuzz 2 (offset 2 lines).
applying patch /nix/store/l042hpvp785l8424slj5nqrncrh6jmzm-no_updates_dialog.patch
patching file src/calibre/gui2/main.py
Hunk #1 succeeded at 59 (offset 22 lines).
applying patch /nix/store/qdaan22nwhppgj0df96gs02wzg006x3s-dont_build_unrar_plugin.patch
patching file src/calibre/ebooks/metadata/archive.py
Hunk #1 succeeded at 69 (offset 25 lines).
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing

*
* Running build
*

Building 24 extensions
Compiling 35 files...
g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/qdy5zcdxx836cn4iiwz19kz7i57pqnjr-hunspell-1.7.0-dev/include/hunspell -c /build/calibre-5.17.0/src/calibre/utils/spell/hunspell_wrapper.cpp -o /build/calibre-5.17.0/build/objects/hunspell/hunspell_wrapper.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c99 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/utils/hyphenation/hyphen.c -o /build/calibre-5.17.0/build/objects/hyphen/hyphen.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c99 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/unicode_names/unicode_names.c -o /build/calibre-5.17.0/build/objects/unicode_names/unicode_names.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/utils/speedup.c -o /build/calibre-5.17.0/build/objects/speedup/speedup.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/utils/certgen.c -o /build/calibre-5.17.0/build/objects/certgen/certgen.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/gui2/tweak_book/editor/syntax/html.c -o /build/calibre-5.17.0/build/objects/html_syntax_highlighter/html.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/tinycss/tokenizer.c -o /build/calibre-5.17.0/build/objects/tokenizer/tokenizer.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/gui2/tweak_book/diff/_patiencediff_c.c -o /build/calibre-5.17.0/build/objects/_patiencediff_c/_patiencediff_c.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/utils/icu.c -o /build/calibre-5.17.0/build/objects/icu/icu.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/utils/matcher.c -o /build/calibre-5.17.0/build/objects/matcher/matcher.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/library/sqlite_custom.c -o /build/calibre-5.17.0/build/objects/sqlite_custom/sqlite_custom.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-5.17.0/src/calibre/utils/lzx -c /build/calibre-5.17.0/src/calibre/utils/lzx/compressor.c -o /build/calibre-5.17.0/build/objects/lzx/compressor.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-5.17.0/src/calibre/utils/lzx -c /build/calibre-5.17.0/src/calibre/utils/lzx/lzxmodule.c -o /build/calibre-5.17.0/build/objects/lzx/lzxmodule.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-5.17.0/src/calibre/utils/lzx -c /build/calibre-5.17.0/src/calibre/utils/lzx/lzc.c -o /build/calibre-5.17.0/build/objects/lzx/lzc.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-5.17.0/src/calibre/utils/lzx -c /build/calibre-5.17.0/src/calibre/utils/lzx/lzxd.c -o /build/calibre-5.17.0/build/objects/lzx/lzxd.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-5.17.0/src/calibre/utils/lzx -c /build/calibre-5.17.0/src/calibre/utils/lzx/lzxc.c -o /build/calibre-5.17.0/build/objects/lzx/lzxc.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/ql88nzza9gbp98vyd1lsnm6f0qxvy4q1-freetype-2.10.4-dev/include/freetype2 -c /build/calibre-5.17.0/src/calibre/utils/fonts/freetype.cpp -o /build/calibre-5.17.0/build/objects/freetype/freetype.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-5.17.0/src/calibre/utils/msdes -c /build/calibre-5.17.0/src/calibre/utils/msdes/msdesmodule.c -o /build/calibre-5.17.0/build/objects/msdes/msdesmodule.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-5.17.0/src/calibre/utils/msdes -c /build/calibre-5.17.0/src/calibre/utils/msdes/des.c -o /build/calibre-5.17.0/build/objects/msdes/des.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/ebooks/compression/palmdoc.c -o /build/calibre-5.17.0/build/objects/cPalmdoc/palmdoc.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/ebooks/djvu/bzzdecoder.c -o /build/calibre-5.17.0/build/objects/bzzdec/bzzdecoder.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include/podofo -c /build/calibre-5.17.0/src/calibre/utils/podofo/output.cpp -o /build/calibre-5.17.0/build/objects/podofo/output.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include/podofo -c /build/calibre-5.17.0/src/calibre/utils/podofo/impose.cpp -o /build/calibre-5.17.0/build/objects/podofo/impose.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include/podofo -c /build/calibre-5.17.0/src/calibre/utils/podofo/images.cpp -o /build/calibre-5.17.0/build/objects/podofo/images.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include/podofo -c /build/calibre-5.17.0/src/calibre/utils/podofo/utils.cpp -o /build/calibre-5.17.0/build/objects/podofo/utils.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include/podofo -c /build/calibre-5.17.0/src/calibre/utils/podofo/doc.cpp -o /build/calibre-5.17.0/build/objects/podofo/doc.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include/podofo -c /build/calibre-5.17.0/src/calibre/utils/podofo/outlines.cpp -o /build/calibre-5.17.0/build/objects/podofo/outlines.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include/podofo -c /build/calibre-5.17.0/src/calibre/utils/podofo/outline.cpp -o /build/calibre-5.17.0/build/objects/podofo/outline.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include/podofo -c /build/calibre-5.17.0/src/calibre/utils/podofo/fonts.cpp -o /build/calibre-5.17.0/build/objects/podofo/fonts.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include/podofo -c /build/calibre-5.17.0/src/calibre/utils/podofo/podofo.cpp -o /build/calibre-5.17.0/build/objects/podofo/podofo.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/srv/html_as_json.cpp -o /build/calibre-5.17.0/build/objects/html_as_json/html_as_json.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -std=c++14 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-5.17.0/src/perfect-hashing -c /build/calibre-5.17.0/src/calibre/srv/fast_css_transform.cpp -o /build/calibre-5.17.0/build/objects/fast_css_transform/fast_css_transform.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/devices/libusb/libusb.c -o /build/calibre-5.17.0/build/objects/libusb/libusb.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/devices/mtp/unix/libmtp.c -o /build/calibre-5.17.0/build/objects/libmtp/libmtp.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-5.17.0/src/calibre/devices/mtp/unix/devices.c -o /build/calibre-5.17.0/build/objects/libmtp/devices.o

Linking 21 files...
g++ /build/calibre-5.17.0/build/objects/hunspell/hunspell_wrapper.o -o /build/calibre-5.17.0/src/calibre/plugins/hunspell.so -Wall -shared -lpython3.9 -L/nix/store/52l4k58ycwq1xc8z5wsk379q2ay0n7bb-hunspell-1.7.0/lib -lhunspell-1.7

gcc /build/calibre-5.17.0/build/objects/hyphen/hyphen.o -o /build/calibre-5.17.0/src/calibre/plugins/hyphen.so -Wall -shared -lpython3.9 -lhyphen

gcc /build/calibre-5.17.0/build/objects/unicode_names/unicode_names.o -o /build/calibre-5.17.0/src/calibre/plugins/unicode_names.so -Wall -shared -lpython3.9

gcc /build/calibre-5.17.0/build/objects/speedup/speedup.o -o /build/calibre-5.17.0/src/calibre/plugins/speedup.so -Wall -shared -lpython3.9 -lm

gcc /build/calibre-5.17.0/build/objects/certgen/certgen.o -o /build/calibre-5.17.0/src/calibre/plugins/certgen.so -Wall -shared -lpython3.9 -lcrypto

gcc /build/calibre-5.17.0/build/objects/html_syntax_highlighter/html.o -o /build/calibre-5.17.0/src/calibre/plugins/html_syntax_highlighter.so -Wall -shared -lpython3.9

gcc /build/calibre-5.17.0/build/objects/tokenizer/tokenizer.o -o /build/calibre-5.17.0/src/calibre/plugins/tokenizer.so -Wall -shared -lpython3.9

gcc /build/calibre-5.17.0/build/objects/_patiencediff_c/_patiencediff_c.o -o /build/calibre-5.17.0/src/calibre/plugins/_patiencediff_c.so -Wall -shared -lpython3.9

gcc /build/calibre-5.17.0/build/objects/icu/icu.o -o /build/calibre-5.17.0/src/calibre/plugins/icu.so -Wall -shared -lpython3.9 -licudata -licui18n -licuuc -licuio

gcc /build/calibre-5.17.0/build/objects/matcher/matcher.o -o /build/calibre-5.17.0/src/calibre/plugins/matcher.so -Wall -shared -lpython3.9 -licudata -licui18n -licuuc -licuio

gcc /build/calibre-5.17.0/build/objects/sqlite_custom/sqlite_custom.o -o /build/calibre-5.17.0/src/calibre/plugins/sqlite_custom.so -Wall -shared -lpython3.9

gcc /build/calibre-5.17.0/build/objects/lzx/compressor.o /build/calibre-5.17.0/build/objects/lzx/lzxmodule.o /build/calibre-5.17.0/build/objects/lzx/lzc.o /build/calibre-5.17.0/build/objects/lzx/lzxd.o /build/calibre-5.17.0/build/objects/lzx/lzxc.o -o /build/calibre-5.17.0/src/calibre/plugins/lzx.so -Wall -shared -lpython3.9

g++ /build/calibre-5.17.0/build/objects/freetype/freetype.o -o /build/calibre-5.17.0/src/calibre/plugins/freetype.so -Wall -shared -lpython3.9 -L/nix/store/d7gldi24058s3jk0ssn4ghr7mj8w4nca-freetype-2.10.4/lib -lfreetype

gcc /build/calibre-5.17.0/build/objects/msdes/msdesmodule.o /build/calibre-5.17.0/build/objects/msdes/des.o -o /build/calibre-5.17.0/src/calibre/plugins/msdes.so -Wall -shared -lpython3.9

gcc /build/calibre-5.17.0/build/objects/cPalmdoc/palmdoc.o -o /build/calibre-5.17.0/src/calibre/plugins/cPalmdoc.so -Wall -shared -lpython3.9

gcc /build/calibre-5.17.0/build/objects/bzzdec/bzzdecoder.o -o /build/calibre-5.17.0/src/calibre/plugins/bzzdec.so -Wall -shared -lpython3.9

g++ /build/calibre-5.17.0/build/objects/podofo/output.o /build/calibre-5.17.0/build/objects/podofo/impose.o /build/calibre-5.17.0/build/objects/podofo/images.o /build/calibre-5.17.0/build/objects/podofo/utils.o /build/calibre-5.17.0/build/objects/podofo/doc.o /build/calibre-5.17.0/build/objects/podofo/outlines.o /build/calibre-5.17.0/build/objects/podofo/outline.o /build/calibre-5.17.0/build/objects/podofo/fonts.o /build/calibre-5.17.0/build/objects/podofo/podofo.o -o /build/calibre-5.17.0/src/calibre/plugins/podofo.so -Wall -shared -lpython3.9 -L/nix/store/np4f7wvx6kpp4i3yxz1qmzmzwdnq2d0l-podofo-0.9.7-lib/lib -lpodofo

g++ /build/calibre-5.17.0/build/objects/html_as_json/html_as_json.o -o /build/calibre-5.17.0/src/calibre/plugins/html_as_json.so -Wall -shared -lpython3.9

g++ /build/calibre-5.17.0/build/objects/fast_css_transform/fast_css_transform.o -o /build/calibre-5.17.0/src/calibre/plugins/fast_css_transform.so -Wall -shared -lpython3.9

gcc /build/calibre-5.17.0/build/objects/libusb/libusb.o -o /build/calibre-5.17.0/src/calibre/plugins/libusb.so -Wall -shared -lpython3.9 -lusb-1.0

gcc /build/calibre-5.17.0/build/objects/libmtp/libmtp.o /build/calibre-5.17.0/build/objects/libmtp/devices.o -o /build/calibre-5.17.0/src/calibre/plugins/libmtp.so -Wall -shared -lpython3.9 -lmtp

SIPing 3 files...
/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/bin/python3.9 -c import os; os.chdir('/build/calibre-5.17.0/build/pyqt/pictureflow'); from sipbuild.tools.build import main; main(); --verbose --no-make --qmake /nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake
Querying qmake about your Qt installation...
/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake -query
These bindings will be built: pictureflow.
Generating the pictureflow bindings...
Generating the .pro file for the pictureflow module...
Generating the top-level .pro file...
Generating the Makefiles...
/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake -recursive pictureflow.pro
Info: creating stash file /build/calibre-5.17.0/build/pyqt/pictureflow/build/.qmake.stash
Reading /build/calibre-5.17.0/build/pyqt/pictureflow/build/pictureflow/pictureflow.pro
The project has been built.

/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/bin/python3.9 -c import os; os.chdir('/build/calibre-5.17.0/build/pyqt/progress_indicator'); from sipbuild.tools.build import main; main(); --verbose --no-make --qmake /nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake
Querying qmake about your Qt installation...
/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake -query
These bindings will be built: pictureflow.
Generating the pictureflow bindings...
Generating the .pro file for the progress_indicator module...
Generating the top-level .pro file...
Generating the Makefiles...
/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake -recursive progress_indicator.pro
Info: creating stash file /build/calibre-5.17.0/build/pyqt/progress_indicator/build/.qmake.stash
Reading /build/calibre-5.17.0/build/pyqt/progress_indicator/build/progress_indicator/progress_indicator.pro
The project has been built.

/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/bin/python3.9 -c import os; os.chdir('/build/calibre-5.17.0/build/pyqt/imageops'); from sipbuild.tools.build import main; main(); --verbose --no-make --qmake /nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake
Querying qmake about your Qt installation...
/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake -query
These bindings will be built: pictureflow.
Generating the pictureflow bindings...
Generating the .pro file for the imageops module...
Generating the top-level .pro file...
Generating the Makefiles...
/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake -recursive imageops.pro
Info: creating stash file /build/calibre-5.17.0/build/pyqt/imageops/build/.qmake.stash
Reading /build/calibre-5.17.0/build/pyqt/imageops/build/imageops/imageops.pro
The project has been built.

####### Building pictureflow extension #######
cd pictureflow/ && ( test -e Makefile || /nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake -o Makefile /build/calibre-5.17.0/build/pyqt/pictureflow/build/pictureflow/pictureflow.pro ) && make -f Makefile
make[1]: Entering directory '/build/calibre-5.17.0/build/pyqt/pictureflow/build/pictureflow'
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/pictureflow -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o sippictureflowcmodule.o sippictureflowcmodule.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/pictureflow -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o sippictureflowPictureFlow.o sippictureflowPictureFlow.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/pictureflow -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o sippictureflowFlowImages.o sippictureflowFlowImages.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/pictureflow -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o pictureflow.o ../../../../../src/calibre/gui2/pictureflow/pictureflow.cpp
g++ -pipe -O2 -fno-exceptions -Wall -Wextra -dM -E -o moc_predefs.h /nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/features/data/dummy.cpp
/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/moc -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB --include /build/calibre-5.17.0/build/pyqt/pictureflow/build/pictureflow/moc_predefs.h -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -I/build/calibre-5.17.0/build/pyqt/pictureflow/build/pictureflow -I/build/calibre-5.17.0/build/pyqt/pictureflow/build/pictureflow -I/build/calibre-5.17.0/build/pyqt/pictureflow/build -I/build/calibre-5.17.0/src/calibre/gui2/pictureflow -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include -I/nix/store/1yfjzqywgdrllq3cxvr5b7bkaa12ana4-libxml2-2.9.12-dev/include -I/nix/store/gxhfbfaqkh5pna8ap5xajjzlcj2dcp4y-zlib-1.2.11-dev/include -I/nix/store/wfwyqavhqwnqrjgq1jyhg2g9g6ya9awf-libxslt-1.1.34-dev/include -I/nix/store/qsl4jjnr5ji16nl636kdj24iiasj1ws4-openssl-1.1.1k-dev/include -I/nix/store/fiacxkszwy3gah3jx8c2g6rby5sj5g3c-sqlite-3.35.5-dev/include -I/nix/store/8z6xcnagxrgzs6hm5n7rvw7fqffgdlva-harfbuzz-2.8.1-dev/include -I/nix/store/6iwy5bxv8p64fizdd9m6277x8sbgaqq4-graphite2-1.3.14/include -I/nix/store/gn3qqpj4zi49pyjg5mf30aks07k49650-icu4c-69.1-dev/include -I/nix/store/qk9wf7rxzpi3b2yjsrglfy2ji482yscx-libjpeg-turbo-2.1.0-dev/include -I/nix/store/4kiqgcp4zjg25hpwm8mpv12hfi1qwiba-libpng-apng-1.6.37-dev/include -I/nix/store/63s3m6ifs7lcfx8icz7gz59qzabkww6z-pcre2-10.36-dev/include -I/nix/store/4ipg90ns4kx9p5qpwj0f6d6ysgf9x9lx-dbus-1.12.20-dev/include -I/nix/store/3lr9nqspakav45w936rb4y5q4hlps87b-expat-2.4.1-dev/include -I/nix/store/6l8vy0rpikcw0j1xw67qf983sqpxcfzp-glib-2.68.3-dev/include -I/nix/store/dxlyb8r1nxvjmak635rm1r654ig69z02-libffi-3.3-dev/include -I/nix/store/vyy5f2lnkq1b3r7rr79x1hwwcj2di3w6-gettext-0.21/include -I/nix/store/sxxkqm7smpdxwi985a047mvxdmgaw2bf-glibc-iconv-2.33/include -I/nix/store/hd68r4arz1smy4skafkvwzw5q2r61hk8-systemd-247.6-dev/include -I/nix/store/0fqvkh0lz98bn2zwiarfij48dzblg9r8-fontconfig-2.13.94-dev/include -I/nix/store/ql88nzza9gbp98vyd1lsnm6f0qxvy4q1-freetype-2.10.4-dev/include -I/nix/store/lsfybn0mjjdx8qa6zf9n98xq2vj5fvy7-bzip2-1.0.6.0.2-dev/include -I/nix/store/s8dw25jfsqrx40q5m8rx8g4r48nnvbkb-libX11-1.7.2-dev/include -I/nix/store/z8k375ymlx56l6mhm6y37sfb8s06mxd0-xorgproto-2021.4/include -I/nix/store/mjcc6qjh7r729m3cnl8yh61pg07hqpxr-libxcb-1.14-dev/include -I/nix/store/brda65m3j4kym70mmvhn1j90gaysvpcs-libXcomposite-0.4.5-dev/include -I/nix/store/42ds8bnqg6sghqq6q4hm0f8xgryhk7q2-libXfixes-6.0.0-dev/include -I/nix/store/ibmnb203lx07sx840kqyjzjyms6kjplh-libXext-1.3.4-dev/include -I/nix/store/iyymggidpjja58ljzwl2vfbfyr8a8j4x-libXau-1.0.9-dev/include -I/nix/store/0b5zdahpxdrlfrz51nqy3zgcqicrmz0l-libXi-1.7.10-dev/include -I/nix/store/j97a7zpxj4fqni648zz369mdmr44sb8x-libXrender-0.9.10-dev/include -I/nix/store/wrqc8hc63z7h9h43m9bk6wys6m8vhr93-libxkbcommon-1.3.0-dev/include -I/nix/store/5r5yzwn6g1hms6x8lfbgw98k2q3ms4zf-xcb-util-0.4.0-dev/include -I/nix/store/g55p08rf2015pnv3vxags4x2lyfzdx6g-xcb-util-image-0.4.0-dev/include -I/nix/store/grszdh2mhv2vmxjs4cb6mcn7509w23r8-xcb-util-keysyms-0.4.0-dev/include -I/nix/store/zw64zbh837fncv6sch26a5clax4xnw9r-xcb-util-renderutil-0.3.9-dev/include -I/nix/store/4mx3p4laxfrn4a96hrmnqx7zi9yz002b-xcb-util-wm-0.4.1-dev/include -I/nix/store/dqjnf237plah6xbj3yibd4j199sz5acd-libGL-1.3.3-dev/include -I/nix/store/rh2q61k42s4jyf5bswidyxyj8wiqbfwx-qtwayland-5.15.2-dev/include -I/nix/store/9dlm6a8mnihxsid78vq8i75b7z2hwna0-qtdeclarative-5.15.2-dev/include -I/nix/store/v4q7h8l1y56vmappja5nm9a1hlbz7wiv-qtsvg-5.15.2-dev/include -I/nix/store/cxk8smlj2fzkf60yzkhwqs0s239l1dyj-chmlib-0.40a/include -I/nix/store/qdy5zcdxx836cn4iiwz19kz7i57pqnjr-hunspell-1.7.0-dev/include -I/nix/store/gdjgnjplvfzgffdsbi2xyzrxnz6lpnnf-hyphen-2.8.8/include -I/nix/store/phbm6a24xfz7fy6v499q6hbi2a77vsdr-imagemagick-7.1.0-2-dev/include -I/nix/store/35nxkhg1n97l00amz5vxw1b1nvf2907r-lcms2-2.12-dev/include -I/nix/store/g205b57giaak7zwjsv8qn9nb2xfjcy02-libtiff-4.3.0-dev/include -I/nix/store/0zjn0yz6hy9r57jscib0va2jyabv8v6y-xz-5.2.5-dev/include -I/nix/store/jjnfj8kiv47pqlnam00phamqmk3k5425-libXt-1.2.1-dev/include -I/nix/store/18nzsmi8pifmdkly7bh5d9497ls22589-libSM-1.2.3-dev/include -I/nix/store/sjy0n2jv8wmh3nyd1vp8spvkrwmbc1vr-libICE-1.0.10-dev/include -I/nix/store/sq5xwqxisd0favjpvr5crni7zwvarilg-libwebp-1.1.0/include -I/nix/store/anw18s6n6wxwhy9wlg91nz3ha6afvp29-libmtp-1.1.18-dev/include -I/nix/store/jmhq844mxk5qw07lh6a4myq86a417xzk-libusb-1.0.24-dev/include -I/nix/store/5b1xnpidzy10xr6in91nriiq2grbccmf-systemd-minimal-247.6-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/nwnxgqnw5ah2yxvxl9w3ql1mkfpl8j9x-poppler-utils-21.06.1-dev/include -I/nix/store/9g6jf45xylymikm64s1px9zrsa0l2bkw-openjpeg-2.4.0-dev/include -I/nix/store/c5vgx2wmnyx1a00jwpwyy7vad6yaqnhj-cairo-1.16.0-dev/include -I/nix/store/bz978lkvmigdb1diq4frnfr0dvihbzly-pixman-0.38.4/include -I/nix/store/ph7vn6prgils7vpa87dajxk7817gblsy-curl-7.76.1-dev/include -I/nix/store/d31bcv7pvwwy03cpnzv3sc0p3rhgxz29-nghttp2-1.43.0-dev/include -I/nix/store/g7aphzqms0p70bywwlnkhw9m9zs8iqvf-libidn-1.37-dev/include -I/nix/store/mhg4i7mpna2y0cx4m1yy0m6pybii5wmg-libkrb5-1.18-dev/include -I/nix/store/9rfg2ml9lmm7phlcyx8kzyc6m7sm0mpk-libssh2-1.9.0-dev/include -I/nix/store/519mf0va4bwvnppllmbg5m3izk4pz9l9-brotli-1.0.9-dev/include -I/nix/store/v1s51h6s92x7f2a614wgw2n0slg17gyb-nss-3.67-dev/include -I/nix/store/nv5jcki2q0zfk0xp5vd6n87sfrraiy5p-nspr-4.31-dev/include -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include -I/nix/store/y12vj44sgj7g53cvpalih92amwvcsxkc-python3.9-dbus-python-1.2.16-dev/include -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include/c++/10.3.0 -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include/c++/10.3.0/x86_64-unknown-linux-gnu -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include/c++/10.3.0/backward -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/include -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/include-fixed -I/nix/store/bq095znl868pg40844laf50fv701s9k2-glibc-2.33-47-dev/include ../../../../../src/calibre/gui2/pictureflow/pictureflow.h -o moc_pictureflow.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/pictureflow -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o moc_pictureflow.o moc_pictureflow.cpp
rm -f libpictureflow.so
g++ -Wl,--version-script=pictureflow.exp -Wl,-O1 -Wl,-rpath,/nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib -shared -o libpictureflow.so sippictureflowcmodule.o sippictureflowPictureFlow.o sippictureflowFlowImages.o pictureflow.o moc_pictureflow.o  -L/nix/store/v9n1id9apyhc7midsxx1j45l6df922x5-libGL-1.3.3/lib /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Widgets.so /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Gui.so /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Core.so -L/nix/store/zf44435sdgyys6rxanbbyns62n7fzv7j-libglvnd-1.3.3/lib -lGL -lpthread
cp -f libpictureflow.so pictureflow.cpython-39-x86_64-linux-gnu.so
make[1]: Leaving directory '/build/calibre-5.17.0/build/pyqt/pictureflow/build/pictureflow'

####### Building progress_indicator extension #######
cd progress_indicator/ && ( test -e Makefile || /nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake -o Makefile /build/calibre-5.17.0/build/pyqt/progress_indicator/build/progress_indicator/progress_indicator.pro ) && make -f Makefile
make[1]: Entering directory '/build/calibre-5.17.0/build/pyqt/progress_indicator/build/progress_indicator'
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o sipprogress_indicatorcmodule.o sipprogress_indicatorcmodule.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o sipprogress_indicatorQHash18000100QString.o sipprogress_indicatorQHash18000100QString.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o sipprogress_indicatorQProgressIndicator.o sipprogress_indicatorQProgressIndicator.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o sipprogress_indicatorSpinAnimator.o sipprogress_indicatorSpinAnimator.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o QProgressIndicator.o ../../../../../src/calibre/gui2/progress_indicator/QProgressIndicator.cpp
g++ -pipe -O2 -fno-exceptions -Wall -Wextra -dM -E -o moc_predefs.h /nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/features/data/dummy.cpp
/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/moc -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB --include /build/calibre-5.17.0/build/pyqt/progress_indicator/build/progress_indicator/moc_predefs.h -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -I/build/calibre-5.17.0/build/pyqt/progress_indicator/build/progress_indicator -I/build/calibre-5.17.0/build/pyqt/progress_indicator/build/progress_indicator -I/build/calibre-5.17.0/build/pyqt/progress_indicator/build -I/build/calibre-5.17.0/src/calibre/gui2/progress_indicator -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include -I/nix/store/1yfjzqywgdrllq3cxvr5b7bkaa12ana4-libxml2-2.9.12-dev/include -I/nix/store/gxhfbfaqkh5pna8ap5xajjzlcj2dcp4y-zlib-1.2.11-dev/include -I/nix/store/wfwyqavhqwnqrjgq1jyhg2g9g6ya9awf-libxslt-1.1.34-dev/include -I/nix/store/qsl4jjnr5ji16nl636kdj24iiasj1ws4-openssl-1.1.1k-dev/include -I/nix/store/fiacxkszwy3gah3jx8c2g6rby5sj5g3c-sqlite-3.35.5-dev/include -I/nix/store/8z6xcnagxrgzs6hm5n7rvw7fqffgdlva-harfbuzz-2.8.1-dev/include -I/nix/store/6iwy5bxv8p64fizdd9m6277x8sbgaqq4-graphite2-1.3.14/include -I/nix/store/gn3qqpj4zi49pyjg5mf30aks07k49650-icu4c-69.1-dev/include -I/nix/store/qk9wf7rxzpi3b2yjsrglfy2ji482yscx-libjpeg-turbo-2.1.0-dev/include -I/nix/store/4kiqgcp4zjg25hpwm8mpv12hfi1qwiba-libpng-apng-1.6.37-dev/include -I/nix/store/63s3m6ifs7lcfx8icz7gz59qzabkww6z-pcre2-10.36-dev/include -I/nix/store/4ipg90ns4kx9p5qpwj0f6d6ysgf9x9lx-dbus-1.12.20-dev/include -I/nix/store/3lr9nqspakav45w936rb4y5q4hlps87b-expat-2.4.1-dev/include -I/nix/store/6l8vy0rpikcw0j1xw67qf983sqpxcfzp-glib-2.68.3-dev/include -I/nix/store/dxlyb8r1nxvjmak635rm1r654ig69z02-libffi-3.3-dev/include -I/nix/store/vyy5f2lnkq1b3r7rr79x1hwwcj2di3w6-gettext-0.21/include -I/nix/store/sxxkqm7smpdxwi985a047mvxdmgaw2bf-glibc-iconv-2.33/include -I/nix/store/hd68r4arz1smy4skafkvwzw5q2r61hk8-systemd-247.6-dev/include -I/nix/store/0fqvkh0lz98bn2zwiarfij48dzblg9r8-fontconfig-2.13.94-dev/include -I/nix/store/ql88nzza9gbp98vyd1lsnm6f0qxvy4q1-freetype-2.10.4-dev/include -I/nix/store/lsfybn0mjjdx8qa6zf9n98xq2vj5fvy7-bzip2-1.0.6.0.2-dev/include -I/nix/store/s8dw25jfsqrx40q5m8rx8g4r48nnvbkb-libX11-1.7.2-dev/include -I/nix/store/z8k375ymlx56l6mhm6y37sfb8s06mxd0-xorgproto-2021.4/include -I/nix/store/mjcc6qjh7r729m3cnl8yh61pg07hqpxr-libxcb-1.14-dev/include -I/nix/store/brda65m3j4kym70mmvhn1j90gaysvpcs-libXcomposite-0.4.5-dev/include -I/nix/store/42ds8bnqg6sghqq6q4hm0f8xgryhk7q2-libXfixes-6.0.0-dev/include -I/nix/store/ibmnb203lx07sx840kqyjzjyms6kjplh-libXext-1.3.4-dev/include -I/nix/store/iyymggidpjja58ljzwl2vfbfyr8a8j4x-libXau-1.0.9-dev/include -I/nix/store/0b5zdahpxdrlfrz51nqy3zgcqicrmz0l-libXi-1.7.10-dev/include -I/nix/store/j97a7zpxj4fqni648zz369mdmr44sb8x-libXrender-0.9.10-dev/include -I/nix/store/wrqc8hc63z7h9h43m9bk6wys6m8vhr93-libxkbcommon-1.3.0-dev/include -I/nix/store/5r5yzwn6g1hms6x8lfbgw98k2q3ms4zf-xcb-util-0.4.0-dev/include -I/nix/store/g55p08rf2015pnv3vxags4x2lyfzdx6g-xcb-util-image-0.4.0-dev/include -I/nix/store/grszdh2mhv2vmxjs4cb6mcn7509w23r8-xcb-util-keysyms-0.4.0-dev/include -I/nix/store/zw64zbh837fncv6sch26a5clax4xnw9r-xcb-util-renderutil-0.3.9-dev/include -I/nix/store/4mx3p4laxfrn4a96hrmnqx7zi9yz002b-xcb-util-wm-0.4.1-dev/include -I/nix/store/dqjnf237plah6xbj3yibd4j199sz5acd-libGL-1.3.3-dev/include -I/nix/store/rh2q61k42s4jyf5bswidyxyj8wiqbfwx-qtwayland-5.15.2-dev/include -I/nix/store/9dlm6a8mnihxsid78vq8i75b7z2hwna0-qtdeclarative-5.15.2-dev/include -I/nix/store/v4q7h8l1y56vmappja5nm9a1hlbz7wiv-qtsvg-5.15.2-dev/include -I/nix/store/cxk8smlj2fzkf60yzkhwqs0s239l1dyj-chmlib-0.40a/include -I/nix/store/qdy5zcdxx836cn4iiwz19kz7i57pqnjr-hunspell-1.7.0-dev/include -I/nix/store/gdjgnjplvfzgffdsbi2xyzrxnz6lpnnf-hyphen-2.8.8/include -I/nix/store/phbm6a24xfz7fy6v499q6hbi2a77vsdr-imagemagick-7.1.0-2-dev/include -I/nix/store/35nxkhg1n97l00amz5vxw1b1nvf2907r-lcms2-2.12-dev/include -I/nix/store/g205b57giaak7zwjsv8qn9nb2xfjcy02-libtiff-4.3.0-dev/include -I/nix/store/0zjn0yz6hy9r57jscib0va2jyabv8v6y-xz-5.2.5-dev/include -I/nix/store/jjnfj8kiv47pqlnam00phamqmk3k5425-libXt-1.2.1-dev/include -I/nix/store/18nzsmi8pifmdkly7bh5d9497ls22589-libSM-1.2.3-dev/include -I/nix/store/sjy0n2jv8wmh3nyd1vp8spvkrwmbc1vr-libICE-1.0.10-dev/include -I/nix/store/sq5xwqxisd0favjpvr5crni7zwvarilg-libwebp-1.1.0/include -I/nix/store/anw18s6n6wxwhy9wlg91nz3ha6afvp29-libmtp-1.1.18-dev/include -I/nix/store/jmhq844mxk5qw07lh6a4myq86a417xzk-libusb-1.0.24-dev/include -I/nix/store/5b1xnpidzy10xr6in91nriiq2grbccmf-systemd-minimal-247.6-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/nwnxgqnw5ah2yxvxl9w3ql1mkfpl8j9x-poppler-utils-21.06.1-dev/include -I/nix/store/9g6jf45xylymikm64s1px9zrsa0l2bkw-openjpeg-2.4.0-dev/include -I/nix/store/c5vgx2wmnyx1a00jwpwyy7vad6yaqnhj-cairo-1.16.0-dev/include -I/nix/store/bz978lkvmigdb1diq4frnfr0dvihbzly-pixman-0.38.4/include -I/nix/store/ph7vn6prgils7vpa87dajxk7817gblsy-curl-7.76.1-dev/include -I/nix/store/d31bcv7pvwwy03cpnzv3sc0p3rhgxz29-nghttp2-1.43.0-dev/include -I/nix/store/g7aphzqms0p70bywwlnkhw9m9zs8iqvf-libidn-1.37-dev/include -I/nix/store/mhg4i7mpna2y0cx4m1yy0m6pybii5wmg-libkrb5-1.18-dev/include -I/nix/store/9rfg2ml9lmm7phlcyx8kzyc6m7sm0mpk-libssh2-1.9.0-dev/include -I/nix/store/519mf0va4bwvnppllmbg5m3izk4pz9l9-brotli-1.0.9-dev/include -I/nix/store/v1s51h6s92x7f2a614wgw2n0slg17gyb-nss-3.67-dev/include -I/nix/store/nv5jcki2q0zfk0xp5vd6n87sfrraiy5p-nspr-4.31-dev/include -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include -I/nix/store/y12vj44sgj7g53cvpalih92amwvcsxkc-python3.9-dbus-python-1.2.16-dev/include -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include/c++/10.3.0 -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include/c++/10.3.0/x86_64-unknown-linux-gnu -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include/c++/10.3.0/backward -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/include -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/include-fixed -I/nix/store/bq095znl868pg40844laf50fv701s9k2-glibc-2.33-47-dev/include ../../../../../src/calibre/gui2/progress_indicator/QProgressIndicator.h -o moc_QProgressIndicator.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o moc_QProgressIndicator.o moc_QProgressIndicator.cpp
rm -f libprogress_indicator.so
g++ -Wl,--version-script=progress_indicator.exp -Wl,-O1 -Wl,-rpath,/nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib -shared -o libprogress_indicator.so sipprogress_indicatorcmodule.o sipprogress_indicatorQHash18000100QString.o sipprogress_indicatorQProgressIndicator.o sipprogress_indicatorSpinAnimator.o QProgressIndicator.o moc_QProgressIndicator.o  -L/nix/store/v9n1id9apyhc7midsxx1j45l6df922x5-libGL-1.3.3/lib /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Widgets.so /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Gui.so /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Core.so -L/nix/store/zf44435sdgyys6rxanbbyns62n7fzv7j-libglvnd-1.3.3/lib -lGL -lpthread
cp -f libprogress_indicator.so progress_indicator.cpython-39-x86_64-linux-gnu.so
make[1]: Leaving directory '/build/calibre-5.17.0/build/pyqt/progress_indicator/build/progress_indicator'

####### Building imageops extension #######
cd imageops/ && ( test -e Makefile || /nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/qmake -o Makefile /build/calibre-5.17.0/build/pyqt/imageops/build/imageops/imageops.pro ) && make -f Makefile
make[1]: Entering directory '/build/calibre-5.17.0/build/pyqt/imageops/build/imageops'
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/imageops -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o sipimageopscmodule.o sipimageopscmodule.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/imageops -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o imageops.o ../../../../../src/calibre/utils/imageops/imageops.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/imageops -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o quantize.o ../../../../../src/calibre/utils/imageops/quantize.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/imageops -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include/python3.9 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtWidgets -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o ordered_dither.o ../../../../../src/calibre/utils/imageops/ordered_dither.cpp
rm -f libimageops.so
g++ -Wl,--version-script=imageops.exp -Wl,-O1 -Wl,-rpath,/nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib -shared -o libimageops.so sipimageopscmodule.o imageops.o quantize.o ordered_dither.o  -L/nix/store/v9n1id9apyhc7midsxx1j45l6df922x5-libGL-1.3.3/lib /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Widgets.so /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Gui.so /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Core.so -L/nix/store/zf44435sdgyys6rxanbbyns62n7fzv7j-libglvnd-1.3.3/lib -lGL -lpthread
cp -f libimageops.so imageops.cpython-39-x86_64-linux-gnu.so
make[1]: Leaving directory '/build/calibre-5.17.0/build/pyqt/imageops/build/imageops'

####### Building headless QPA plugin #######
Info: creating stash file /build/calibre-5.17.0/build/headless/.qmake.stash
Project MESSAGE: This project is using private headers and will therefore be tied to this specific Qt module build version.
Project MESSAGE: Running this project against other versions of the Qt modules may crash at any arbitrary point.
Project MESSAGE: This is not a bug, but a result of using Qt internals. You have been warned!
g++ -pipe -O2 -Wall -Wextra -dM -E -o moc_predefs.h /nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/features/data/dummy.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_FONTDATABASE_SUPPORT_LIB -DQT_SERVICE_SUPPORT_LIB -DQT_EVENTDISPATCHER_SUPPORT_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -I/nix/store/ql88nzza9gbp98vyd1lsnm6f0qxvy4q1-freetype-2.10.4-dev/include/freetype2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport/5.15.2/QtFontDatabaseSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport/5.15.2/QtServiceSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport/5.15.2/QtEventDispatcherSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui/5.15.2/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore/5.15.2/QtCore -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtDBus -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o headless_integration.o /build/calibre-5.17.0/src/calibre/headless/headless_integration.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_FONTDATABASE_SUPPORT_LIB -DQT_SERVICE_SUPPORT_LIB -DQT_EVENTDISPATCHER_SUPPORT_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -I/nix/store/ql88nzza9gbp98vyd1lsnm6f0qxvy4q1-freetype-2.10.4-dev/include/freetype2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport/5.15.2/QtFontDatabaseSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport/5.15.2/QtServiceSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport/5.15.2/QtEventDispatcherSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui/5.15.2/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore/5.15.2/QtCore -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtDBus -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o headless_backingstore.o /build/calibre-5.17.0/src/calibre/headless/headless_backingstore.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_FONTDATABASE_SUPPORT_LIB -DQT_SERVICE_SUPPORT_LIB -DQT_EVENTDISPATCHER_SUPPORT_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -I/nix/store/ql88nzza9gbp98vyd1lsnm6f0qxvy4q1-freetype-2.10.4-dev/include/freetype2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport/5.15.2/QtFontDatabaseSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport/5.15.2/QtServiceSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport/5.15.2/QtEventDispatcherSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui/5.15.2/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore/5.15.2/QtCore -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtDBus -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o fontconfig_database.o /build/calibre-5.17.0/src/calibre/headless/fontconfig_database.cpp
/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/bin/moc -DQT_NO_DEBUG -DQT_PLUGIN -DQT_FONTDATABASE_SUPPORT_LIB -DQT_SERVICE_SUPPORT_LIB -DQT_EVENTDISPATCHER_SUPPORT_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB --include /build/calibre-5.17.0/build/headless/moc_predefs.h -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -I/build/calibre-5.17.0/build/headless -I/nix/store/ql88nzza9gbp98vyd1lsnm6f0qxvy4q1-freetype-2.10.4-dev/include/freetype2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport/5.15.2/QtFontDatabaseSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport/5.15.2/QtServiceSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport/5.15.2/QtEventDispatcherSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui/5.15.2/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore/5.15.2/QtCore -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtDBus -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include -I/nix/store/1yfjzqywgdrllq3cxvr5b7bkaa12ana4-libxml2-2.9.12-dev/include -I/nix/store/gxhfbfaqkh5pna8ap5xajjzlcj2dcp4y-zlib-1.2.11-dev/include -I/nix/store/wfwyqavhqwnqrjgq1jyhg2g9g6ya9awf-libxslt-1.1.34-dev/include -I/nix/store/qsl4jjnr5ji16nl636kdj24iiasj1ws4-openssl-1.1.1k-dev/include -I/nix/store/fiacxkszwy3gah3jx8c2g6rby5sj5g3c-sqlite-3.35.5-dev/include -I/nix/store/8z6xcnagxrgzs6hm5n7rvw7fqffgdlva-harfbuzz-2.8.1-dev/include -I/nix/store/6iwy5bxv8p64fizdd9m6277x8sbgaqq4-graphite2-1.3.14/include -I/nix/store/gn3qqpj4zi49pyjg5mf30aks07k49650-icu4c-69.1-dev/include -I/nix/store/qk9wf7rxzpi3b2yjsrglfy2ji482yscx-libjpeg-turbo-2.1.0-dev/include -I/nix/store/4kiqgcp4zjg25hpwm8mpv12hfi1qwiba-libpng-apng-1.6.37-dev/include -I/nix/store/63s3m6ifs7lcfx8icz7gz59qzabkww6z-pcre2-10.36-dev/include -I/nix/store/4ipg90ns4kx9p5qpwj0f6d6ysgf9x9lx-dbus-1.12.20-dev/include -I/nix/store/3lr9nqspakav45w936rb4y5q4hlps87b-expat-2.4.1-dev/include -I/nix/store/6l8vy0rpikcw0j1xw67qf983sqpxcfzp-glib-2.68.3-dev/include -I/nix/store/dxlyb8r1nxvjmak635rm1r654ig69z02-libffi-3.3-dev/include -I/nix/store/vyy5f2lnkq1b3r7rr79x1hwwcj2di3w6-gettext-0.21/include -I/nix/store/sxxkqm7smpdxwi985a047mvxdmgaw2bf-glibc-iconv-2.33/include -I/nix/store/hd68r4arz1smy4skafkvwzw5q2r61hk8-systemd-247.6-dev/include -I/nix/store/0fqvkh0lz98bn2zwiarfij48dzblg9r8-fontconfig-2.13.94-dev/include -I/nix/store/ql88nzza9gbp98vyd1lsnm6f0qxvy4q1-freetype-2.10.4-dev/include -I/nix/store/lsfybn0mjjdx8qa6zf9n98xq2vj5fvy7-bzip2-1.0.6.0.2-dev/include -I/nix/store/s8dw25jfsqrx40q5m8rx8g4r48nnvbkb-libX11-1.7.2-dev/include -I/nix/store/z8k375ymlx56l6mhm6y37sfb8s06mxd0-xorgproto-2021.4/include -I/nix/store/mjcc6qjh7r729m3cnl8yh61pg07hqpxr-libxcb-1.14-dev/include -I/nix/store/brda65m3j4kym70mmvhn1j90gaysvpcs-libXcomposite-0.4.5-dev/include -I/nix/store/42ds8bnqg6sghqq6q4hm0f8xgryhk7q2-libXfixes-6.0.0-dev/include -I/nix/store/ibmnb203lx07sx840kqyjzjyms6kjplh-libXext-1.3.4-dev/include -I/nix/store/iyymggidpjja58ljzwl2vfbfyr8a8j4x-libXau-1.0.9-dev/include -I/nix/store/0b5zdahpxdrlfrz51nqy3zgcqicrmz0l-libXi-1.7.10-dev/include -I/nix/store/j97a7zpxj4fqni648zz369mdmr44sb8x-libXrender-0.9.10-dev/include -I/nix/store/wrqc8hc63z7h9h43m9bk6wys6m8vhr93-libxkbcommon-1.3.0-dev/include -I/nix/store/5r5yzwn6g1hms6x8lfbgw98k2q3ms4zf-xcb-util-0.4.0-dev/include -I/nix/store/g55p08rf2015pnv3vxags4x2lyfzdx6g-xcb-util-image-0.4.0-dev/include -I/nix/store/grszdh2mhv2vmxjs4cb6mcn7509w23r8-xcb-util-keysyms-0.4.0-dev/include -I/nix/store/zw64zbh837fncv6sch26a5clax4xnw9r-xcb-util-renderutil-0.3.9-dev/include -I/nix/store/4mx3p4laxfrn4a96hrmnqx7zi9yz002b-xcb-util-wm-0.4.1-dev/include -I/nix/store/dqjnf237plah6xbj3yibd4j199sz5acd-libGL-1.3.3-dev/include -I/nix/store/rh2q61k42s4jyf5bswidyxyj8wiqbfwx-qtwayland-5.15.2-dev/include -I/nix/store/9dlm6a8mnihxsid78vq8i75b7z2hwna0-qtdeclarative-5.15.2-dev/include -I/nix/store/v4q7h8l1y56vmappja5nm9a1hlbz7wiv-qtsvg-5.15.2-dev/include -I/nix/store/cxk8smlj2fzkf60yzkhwqs0s239l1dyj-chmlib-0.40a/include -I/nix/store/qdy5zcdxx836cn4iiwz19kz7i57pqnjr-hunspell-1.7.0-dev/include -I/nix/store/gdjgnjplvfzgffdsbi2xyzrxnz6lpnnf-hyphen-2.8.8/include -I/nix/store/phbm6a24xfz7fy6v499q6hbi2a77vsdr-imagemagick-7.1.0-2-dev/include -I/nix/store/35nxkhg1n97l00amz5vxw1b1nvf2907r-lcms2-2.12-dev/include -I/nix/store/g205b57giaak7zwjsv8qn9nb2xfjcy02-libtiff-4.3.0-dev/include -I/nix/store/0zjn0yz6hy9r57jscib0va2jyabv8v6y-xz-5.2.5-dev/include -I/nix/store/jjnfj8kiv47pqlnam00phamqmk3k5425-libXt-1.2.1-dev/include -I/nix/store/18nzsmi8pifmdkly7bh5d9497ls22589-libSM-1.2.3-dev/include -I/nix/store/sjy0n2jv8wmh3nyd1vp8spvkrwmbc1vr-libICE-1.0.10-dev/include -I/nix/store/sq5xwqxisd0favjpvr5crni7zwvarilg-libwebp-1.1.0/include -I/nix/store/anw18s6n6wxwhy9wlg91nz3ha6afvp29-libmtp-1.1.18-dev/include -I/nix/store/jmhq844mxk5qw07lh6a4myq86a417xzk-libusb-1.0.24-dev/include -I/nix/store/5b1xnpidzy10xr6in91nriiq2grbccmf-systemd-minimal-247.6-dev/include -I/nix/store/bmafn4jpahgnzq30sfxkmhzga2axr2bs-podofo-0.9.7-dev/include -I/nix/store/nwnxgqnw5ah2yxvxl9w3ql1mkfpl8j9x-poppler-utils-21.06.1-dev/include -I/nix/store/9g6jf45xylymikm64s1px9zrsa0l2bkw-openjpeg-2.4.0-dev/include -I/nix/store/c5vgx2wmnyx1a00jwpwyy7vad6yaqnhj-cairo-1.16.0-dev/include -I/nix/store/bz978lkvmigdb1diq4frnfr0dvihbzly-pixman-0.38.4/include -I/nix/store/ph7vn6prgils7vpa87dajxk7817gblsy-curl-7.76.1-dev/include -I/nix/store/d31bcv7pvwwy03cpnzv3sc0p3rhgxz29-nghttp2-1.43.0-dev/include -I/nix/store/g7aphzqms0p70bywwlnkhw9m9zs8iqvf-libidn-1.37-dev/include -I/nix/store/mhg4i7mpna2y0cx4m1yy0m6pybii5wmg-libkrb5-1.18-dev/include -I/nix/store/9rfg2ml9lmm7phlcyx8kzyc6m7sm0mpk-libssh2-1.9.0-dev/include -I/nix/store/519mf0va4bwvnppllmbg5m3izk4pz9l9-brotli-1.0.9-dev/include -I/nix/store/v1s51h6s92x7f2a614wgw2n0slg17gyb-nss-3.67-dev/include -I/nix/store/nv5jcki2q0zfk0xp5vd6n87sfrraiy5p-nspr-4.31-dev/include -I/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/include -I/nix/store/y12vj44sgj7g53cvpalih92amwvcsxkc-python3.9-dbus-python-1.2.16-dev/include -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include/c++/10.3.0 -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include/c++/10.3.0/x86_64-unknown-linux-gnu -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include/c++/10.3.0/backward -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/include -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/include -I/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/include-fixed -I/nix/store/bq095znl868pg40844laf50fv701s9k2-glibc-2.33-47-dev/include /build/calibre-5.17.0/src/calibre/headless/main.cpp -o main.moc
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_FONTDATABASE_SUPPORT_LIB -DQT_SERVICE_SUPPORT_LIB -DQT_EVENTDISPATCHER_SUPPORT_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -I/nix/store/ql88nzza9gbp98vyd1lsnm6f0qxvy4q1-freetype-2.10.4-dev/include/freetype2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtFontDatabaseSupport/5.15.2/QtFontDatabaseSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtServiceSupport/5.15.2/QtServiceSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtEventDispatcherSupport/5.15.2/QtEventDispatcherSupport -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui/5.15.2/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtGui -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore/5.15.2 -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore/5.15.2/QtCore -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtDBus -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/zimb45pvmnj0p1pz5nhfsyxjb6850k71-libglvnd-1.3.3-dev/include -I/nix/store/6v8dklzhbphwwgkf1k4j4h89l5vr1ph5-qtbase-5.15.2-dev/mkspecs/linux-g++ -o main.o /build/calibre-5.17.0/src/calibre/headless/main.cpp
rm -f libheadless.so
g++ -Wl,-O1 -Wl,-rpath,/nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib -shared -o libheadless.so main.o headless_integration.o headless_backingstore.o fontconfig_database.o  -L/nix/store/v9n1id9apyhc7midsxx1j45l6df922x5-libGL-1.3.3/lib /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5FontDatabaseSupport.a -L/nix/store/ns3xjnh5sk8cbcw5ay4ynd9mb7i6qwmw-icu4c-69.1/lib -L/nix/store/zg4jsb0s6l9wnzlz8a20hwni9g67ynlc-zlib-1.2.11/lib -L/nix/store/hr033n2j5qyj9wdb48kwl7n1krmzyzw9-libjpeg-turbo-2.1.0/lib -L/nix/store/mfk76q6khi31iwylzj3dld5xza9jlc8q-harfbuzz-2.8.1/lib -L/nix/store/cp2smk79dih0vz099s470lz4ri0bybxv-openssl-1.1.1k/lib -L/nix/store/8cglsipdhl9mcrp5ldvwdwxzig2mh6sz-libX11-1.7.2/lib -L/nix/store/j82a9lvqn5nm5s06i92lyhgbqbrkyrg9-libXext-1.3.4/lib -L/nix/store/r8y8mw8s2ipfjmbxa5vf1jpfw7m2n6g0-libXrender-0.9.10/lib -L/nix/store/qpiaa91lh4dw6aiwhr155a8slv3s0irl-cups-2.3.3-lib/lib -L/nix/store/rsn05rq6mwcsk9qngbf4vcmxhgqghmhg-mariadb-connector-c-3.1.13/lib -L/nix/store/zf44435sdgyys6rxanbbyns62n7fzv7j-libglvnd-1.3.3/lib -L/nix/store/sxj8jgf7zx9m2m4q16gppac90phqbs2q-fontconfig-2.13.94-lib/lib -lfontconfig -L/nix/store/d7gldi24058s3jk0ssn4ghr7mj8w4nca-freetype-2.10.4/lib -lfreetype -lz /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5ServiceSupport.a /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5EventDispatcherSupport.a -L/nix/store/i6z36ml0nm0vl93q9jn40bwjbi5b6r8g-glib-2.68.3/lib -lgthread-2.0 -lglib-2.0 /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Gui.so /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5DBus.so /nix/store/dgwn7s384vq2ar30lpnnmwz7k9l1rg55-qtbase-5.15.2/lib/libQt5Core.so -lGL -lpthread
mv -f libheadless.so /build/calibre-5.17.0/src/calibre/plugins/libheadless.so
* build took 135.0 seconds

*
* Running gui
*

	Compiling form /build/calibre-5.17.0/src/calibre/gui2/filename_pattern.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/wizard/stanza.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/wizard/send_email.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/wizard/library.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/wizard/kindle.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/wizard/finish.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/wizard/device.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/store/basic_config_widget.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/store/stores/mobileread/store_dialog.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/store/stores/mobileread/cache_progress_dialog.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/store/stores/mobileread/adv_search_builder.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/store/search/search.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/store/search/adv_search_builder.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/store/config/search/search_widget.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/store/config/chooser/chooser_widget.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/store/config/chooser/adv_search_builder.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/toolbar.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/template_functions.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/sending.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/search.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/saving.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/save_template.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/plugins.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/plugboard.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/misc.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/metadata_sources.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/look_feel.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/email.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/columns.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/behavior.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/preferences/adding.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/lrf_renderer/main.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/lrf_renderer/config.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/template_dialog.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/tag_list_editor.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/tag_editor.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/tag_categories.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/smartdevice.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/quickview.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/password.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/metadata_bulk.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/match_books.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/jobs.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/edit_authors_dialog.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/drm_error.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/device_category_editor.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/delete_matching_from_device.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/conversion_error.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/confirm_delete_location.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/comments_dialog.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/choose_library.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/choose_format_device.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/dialogs/catalog.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/device_drivers/configwidget.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/xpath_wizard.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/xexp_edit.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/txt_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/txt_input.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/toc.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/structure_detection.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/snb_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/search_and_replace.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/rtf_input.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/regex_builder.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/rb_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/pmlz_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/pdf_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/pdf_input.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/pdb_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/page_setup.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/mobi_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/metadata.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/lrf_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/look_and_feel.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/htmlz_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/heuristics.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/font_key.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/fb2_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/fb2_input.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/epub_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/docx_input.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/debug.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/comic_input.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/convert/azw3_output.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/catalog/catalog_tab_template.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/catalog/catalog_epub_mobi.ui
	Compiling form /build/calibre-5.17.0/src/calibre/gui2/catalog/catalog_bibtex.ui
Compiled 87 forms
Creating images.qrc
* gui took 11.7 seconds

*
* Running install
*

INSTALL paths:
	LIB: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/lib/calibre
	SHARE: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/share/calibre
Installing code to /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/lib/calibre
Installing resources to /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/share/calibre
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/ebook-device
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/ebook-meta
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/ebook-convert
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/ebook-polish
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/markdown-calibre
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/web2disk
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/calibre-server
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/lrf2lrs
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/lrs2lrf
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/calibre-debug
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/calibredb
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/calibre-parallel
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/calibre-customize
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/calibre-complete
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/fetch-ebook-metadata
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/calibre-smtp
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/calibre
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/lrfviewer
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/ebook-viewer
Installing binary: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/bin/ebook-edit
Installing calibre environment module: /nix/store/j03yar7n727lmbhhfjrk2f4hf1bddgb6-calibre-5.17.0/lib/python3.9/site-packages/init_calibre.py
Traceback (most recent call last):
  File "/build/calibre-5.17.0/setup.py", line 119, in <module>
    sys.exit(main())
  File "/build/calibre-5.17.0/setup.py", line 104, in main
    command.run_all(opts)
  File "/build/calibre-5.17.0/setup/__init__.py", line 203, in run_all
    self.run_cmd(self, opts)
  File "/build/calibre-5.17.0/setup/__init__.py", line 199, in run_cmd
    cmd.run(opts)
  File "/build/calibre-5.17.0/setup/install.py", line 154, in run
    self.run_postinstall()
  File "/build/calibre-5.17.0/setup/install.py", line 177, in run_postinstall
    from calibre.linux import PostInstall
  File "/build/calibre-5.17.0/src/calibre/linux.py", line 13, in <module>
    from calibre.customize.ui import all_input_formats
  File "/build/calibre-5.17.0/src/calibre/customize/ui.py", line 18, in <module>
    from calibre.customize.builtins import plugins as builtin_plugins
  File "/build/calibre-5.17.0/src/calibre/customize/builtins.py", line 752, in <module>
    from calibre.devices.smart_device_app.driver import SMART_DEVICE_APP
  File "/build/calibre-5.17.0/src/calibre/devices/smart_device_app/driver.py", line 2044, in <module>
    from zeroconf import (BadTypeInNameException, _HAS_A_TO_Z,
ImportError: cannot import name '_HAS_A_TO_Z' from 'zeroconf' (/nix/store/870agbnrkmv1p2wm1qb3abdbxi561pgd-python3.9-zeroconf-0.32.1/lib/python3.9/site-packages/zeroconf/__init__.py)
</pre>

### Notify maintainers
@pSub @AndersonTorres

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.11.20210716.c6c4a3d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.11pre296557.33d42ad7cf2"`
 - channels(luc): `""`
 - nixpkgs: `/nix/store/v9hyb5cjk6y3w97rp320h3xp246p26nr-source`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: calibre
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131549
