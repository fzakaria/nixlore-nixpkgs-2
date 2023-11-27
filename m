From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 2.4.15.0 -> 2.5.5.0
Date: Mon, 27 Nov 2023 00:27:05 +0000
Message-ID: <260603.c1826959307@nixpkgs.nixlore.dev>
In-Reply-To: <260603@nixpkgs.nixlore.dev>
References: <260603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260603#issuecomment-1826959307
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`osl` is now fixed, but `olive-editor` is the new problem.
`olive-editor` builds on master, but fails here with error:
```
olive-editor> /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/Imath.h:26:13: fatal error: OpenEXR/ImathColor.h: No such file or directory
olive-editor>    26 | #   include <OpenEXR/ImathColor.h>
olive-editor>       |             ^~~~~~~~~~~~~~~~~~~~~~
olive-editor> compilation terminated.
olive-editor> make[2]: *** [app/CMakeFiles/libolive-editor.dir/build.make:1652: app/CMakeFiles/libolive-editor.dir/codec/ffmpeg/ffmpegdecoder.cpp.o] Error 1
olive-editor> make[2]: *** Waiting for unfinished jobs....
olive-editor> In file included from /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/simd.h:51,
olive-editor>                  from /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/fmath.h:44,
olive-editor>                  from /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/hash.h:30,
olive-editor>                  from /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/strutil.h:25,
olive-editor>                  from /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/typedesc.h:29,
olive-editor>                  from /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/attrdelegate.h:13,
olive-editor>                  from /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/paramlist.h:17,
olive-editor>                  from /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/imageio.h:34,
olive-editor>                  from /build/source/build/app/libolive-editor_autogen/CIZAJ4ZDHB/../../../../app/codec/oiio/oiiodecoder.h:24,
olive-editor>                  from /build/source/build/app/libolive-editor_autogen/CIZAJ4ZDHB/moc_oiiodecoder.cpp:9,
olive-editor>                  from /build/source/build/app/libolive-editor_autogen/mocs_compilation.cpp:11:
olive-editor> /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/Imath.h:26:13: fatal error: OpenEXR/ImathColor.h: No such file or directory
olive-editor>    26 | #   include <OpenEXR/ImathColor.h>
olive-editor>       |             ^~~~~~~~~~~~~~~~~~~~~~
olive-editor> compilation terminated.
```
once 23.11 is properly released i don't concider this a blocker
