From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake find_package cannot find files with multi-output derivations
Date: Wed, 12 Aug 2020 02:26:08 +0000
Message-ID: <95232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95232
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the following code

```nix
let
  nixpkgs = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/eac5ef8aa9c0ddd948b20e83d9d7b37cd0132a81.tar.gz";
    sha256 = "1hf4cc8snllb8wxa4c5rvwrdg892sqcq7p7qjq08i5yfj4ifbn9n";
  }) {};
  cmakelists = nixpkgs.writeText "CMakeLists.txt" ''
    project(foo CXX)
    find_package(exiv2)
  '';

in
nixpkgs.runCommandCC "test" {
  nativeBuildInputs = [ nixpkgs.cmake ];
  buildInputs = [ nixpkgs.exiv2 ];
} ''
  cp ${cmakelists} CMakeLists.txt
  cmake .
  touch $out
''
```

fails with

```
CMake Error at /nix/store/1h2qz13p7cj174i4d0mvnmgxfndlx4ip-exiv2-0.27.2-dev/lib/cmake/exiv2/exiv2Config.cmake:85 (message):
  The imported target "exiv2-xmp" references the file

     "/nix/store/1h2qz13p7cj174i4d0mvnmgxfndlx4ip-exiv2-0.27.2-dev/lib/libexiv2-xmp.a"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/1h2qz13p7cj174i4d0mvnmgxfndlx4ip-exiv2-0.27.2-dev/lib/cmake/exiv2/exiv2Config.cmake"

  but not all the files it references.
```

It can be walked around by hardcoding the variable in the `-release.cmake` file: https://github.com/NixOS/nixpkgs/pull/33953

Blocks: https://github.com/NixOS/nixpkgs/issues/77581

cc @orivej

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95232
