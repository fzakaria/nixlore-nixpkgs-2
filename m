From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linphone
Date: Fri, 13 Oct 2023 07:34:36 +0000
Message-ID: <260840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260840
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *linphone*

### Build log
```
/build/source/src/factory/factory.cpp:805:69: error: no match for call to '(std::wstring {aka std::__cxx11::basic_string<wchar_t>}) (const std::string&)'
  805 |         auto matrix = writer.encode(ZXing::TextUtfEncoding::FromUtf8(code), (int)width, (int)height);
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
make[2]: *** [src/CMakeFiles/linphone.dir/build.make:2050: src/CMakeFiles/linphone.dir/factory/factory.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:399: src/CMakeFiles/linphone.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/2721jad7w068niz0l3rdfsg73g5grywh-liblinphone-5.2.98.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/rwa3rahz2d640zvb49bq9ghi2q91wbbf-zxing-cpp-2.1.0/include/ZXing/TextUtfEncoding.h:17:29: note: declared here
       >    17 | [[deprecated]] std::wstring FromUtf8(std::string_view utf8);
       >       |                             ^~~~~~~~
       > /build/source/src/factory/factory.cpp:805:69: error: no match for call to '(std::wstring {aka std::__cxx11::basic_string<wchar_t>}) (const std::string&)'
       >   805 |         auto matrix = writer.encode(ZXing::TextUtfEncoding::FromUtf8(code), (int)width, (int)height);
       >       |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
       > make[2]: *** [src/CMakeFiles/linphone.dir/build.make:2050: src/CMakeFiles/linphone.dir/factory/factory.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:399: src/CMakeFiles/linphone.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/2721jad7w068niz0l3rdfsg73g5grywh-liblinphone-5.2.98.drv'.
error: 1 dependencies of derivation '/nix/store/ckhrhjm4vi8lmahdlb2aphbpvcczjxfp-linphone-desktop-5.0.16.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@jluttine
@wegank

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.20230925.6500b45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/i6hq63805y784dml4j8pgkrz3lryxzld-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260840
