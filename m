From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xxHash derivation should include cmake support
Date: Fri, 14 Jan 2022 13:27:31 +0000
Message-ID: <155007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155007
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently the xxHash package only installs a pkg-config file, however it would be really useful if it could also install cmake support files. There are provided by upstream and are already used by e.g. vcpkg. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. install xxHash
2. CMake support is missing
3. 

### Expected behavior
Cmake support files are installed for xxHash.

### I have made my own derivation of xxHash which looks like this:
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  buildXXHSum ? false,
  buildSharedLibs ? true
}:

stdenv.mkDerivation rec {
  pname = "xxhash";
  version = "0.8.1";

  src = fetchFromGitHub {
    owner = "Cyan4973";
    repo = "xxHash";
    rev = "v${version}";
    sha256 = "sha256-2WoYCO6QRHWrbGP2mK04/sLNTyQLOuL3urVktilAwMA=";
  };

  nativeBuildInputs = [ cmake ];

  configurePhase = ''
    mkdir build
    cmake -S . -B ./build ./cmake_unofficial \
      -DCMAKE_BUILD_TYPE=Release \
      -DXXHASH_BUILD_XXHSUM=${if buildXXHSum then "ON" else "OFF"} \
      -DBUILD_SHARED_LIBS=${if buildSharedLibs then "ON" else "OFF"} \
      -DCMAKE_INSTALL_PREFIX=$out
    '';

  buildPhase = ''
    cmake --build build -j
    '';

  installPhase = ''
    cmake --install build
    '';

  meta = with lib; {
    description = "Extremely fast non-cryptographic hash algorithm.";
    homepage = "https://cyan4973.github.io/xxHash/";
    license = licenses.bsd2;
    platforms = platforms.all;
  };
}
```

I think it would be good if CMake support is included with the official package. Perhaps the above could be integrated with the existing derivation.

### Notify maintainers
@trofi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155007
