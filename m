From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add support for gnuradio on darwin
Date: Tue, 25 Oct 2022 03:34:45 +0000
Message-ID: <197639.c1289931382@nixpkgs.nixlore.dev>
In-Reply-To: <197639@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639#issuecomment-1289931382
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnuradio3_8Packages.osmosdr` fails:

```shell
       last 10 log lines:
       > 55 warnings generated.
       > 56 warnings generated.
       > 53 warnings generated.
       > 48 warnings generated.
       > [ 90%] Linking CXX shared library libgnuradio-osmosdr.dylib
       > ld: file not found: /System/Library/Frameworks/IOKit.framework/Versions/A/IOKit for architecture arm64
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[2]: *** [lib/CMakeFiles/gnuradio-osmosdr.dir/build.make:508: lib/libgnuradio-osmosdr.0.2.0.0.dylib] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:418: lib/CMakeFiles/gnuradio-osmosdr.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/a6h8zf69cxzbdzv89y30i7gf5hs0p8ki-gr-osmosdr-0.2.3.drv'.
```

It is related to `-flat_namespace` and ld trying to access nonexistent file:

```shell
$ otool -L /nix/store/arcqgns45pbj3fkc8m4hq04gxr3l0v9s-libusb-1.0.26/lib/libusb-1.0.0.dylib
/nix/store/arcqgns45pbj3fkc8m4hq04gxr3l0v9s-libusb-1.0.26/lib/libusb-1.0.0.dylib:
        /nix/store/arcqgns45pbj3fkc8m4hq04gxr3l0v9s-libusb-1.0.26/lib/libusb-1.0.0.dylib (compatibility version 4.0.0, current version 4.0.0)
        /usr/lib/libobjc.A.dylib (compatibility version 1.0.0, current version 228.0.0)
        /System/Library/Frameworks/IOKit.framework/Versions/A/IOKit (compatibility version 1.0.0, current version 275.0.0)
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1770.255.0)
        /System/Library/Frameworks/Security.framework/Versions/A/Security (compatibility version 1.0.0, current version 59754.60.13)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```

As suggested by https://github.com/NixOS/nixpkgs/pull/146579/files, the fix is to add IOKit to bulidInputs.
