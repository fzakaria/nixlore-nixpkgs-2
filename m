From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Request: feather-wallet
Date: Tue, 12 Oct 2021 20:59:43 +0000
Message-ID: <141410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141410
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Feather is a free, open-source Monero wallet for Linux, Tails, macOS and Windows. It is written in C++ with the Qt framework.

**Metadata**

* homepage URL: https://featherwallet.org/
* source URL: https://git.featherwallet.org/feather/feather
* license: mit
* platforms: linux, darwin

**Observation**

I even tried to package it but I couldn't go further than this as I receive the following error:

```
CMake Error at src/CMakeLists.txt:101 (add_executable): Target "feather" links to target "Qt5::QSvgPlugin" but the target was not found.  Perhaps a find_package() call is missing for an IMPORTED target, or an ALIAS target is missing?
```

```nix
let monero-seed = pkgs.stdenv.mkDerivation rec {
  pname = "monero-seed";
  version = "0.1.0";
  src = pkgs.fetchgit {
    url = "https://git.featherwallet.org/feather/monero-seed";
    rev = version; 
    sha256 = "sha256-R69/prEulZIcdmWuDlE6vfpFlH9iDC7bzkDXW2+c1Gk="; 
  };
  
  buildInputs = with pkgs; [
    cmake
  ];
};
in
pkgs.stdenv.mkDerivation rec {
  pname = "feather-wallet";
  version = "beta-9";

  src = pkgs.fetchgit {
    url = "https://git.featherwallet.org/feather/feather";
    rev = version; 
    sha256 = "sha256-wDzvBS+MLkJZ4TXKknhXD3YYsEIZmWKxH2IKTgPBLrc="; 
    fetchSubmodules = true;
  };
  nativeBuildInputs = with pkgs; [
    pkg-config
    libsForQt5.qt5.wrapQtAppsHook
  ];

  buildInputs = with pkgs; [
    cmake
    openssl

    boost
    expat
    gnupg
    hidapi

    libsForQt5.qt5.qtbase
    libsForQt5.qt5.qtsvg
    libsForQt5.qt5.qtwebsockets

    libgcrypt
    libsodium
    libudev0-shim
    libunwind
    libusb1
    libzip

    monero-seed
    protobuf
    qrencode
    zbar
    zeromq
  ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141410
