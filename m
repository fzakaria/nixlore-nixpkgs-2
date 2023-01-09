From: "epigramengineer" <epigramengineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Init JoyShockMapper at v3.4.0
Date: Mon, 09 Jan 2023 02:37:25 +0000
Message-ID: <209810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209810
X-GitHub-Login: epigramengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The goal of JoyShockMapper is to enable you to play PC games with DS, DS4, JoyCons, and Pro Controllers even better than you can on their respective consoles

**Metadata**

* homepage URL: https://github.com/Electronicks/JoyShockMapper
* source URL: https://github.com/Electronicks/JoyShockMapper
* license: mit
* platforms: unix


**My Attempt at a Derivation which fails to build :(**

```
pkgs.stdenv.mkDerivation rec {
  pname = "JoyShockMapper";
  version = "3.4.0";

  src = pkgs.fetchFromGitHub {
    owner = "Electronicks";
    repo = "JoyShockMapper";
    rev = "v${version}";
    sha256 = "sha256-BOXDqLvBIXD2nCoDHJxDdew5ATPlG6ZaMR+I+LQDbTE=";
  };

  buildInputs = with pkgs; [
    gnumake
    clang
    cmake
    gtk3
    libappindicator
    libevdev
    libusb1
    SDL2
    hidapi

    pcre2
    glib
    pkg-config
  ];

  nativeBuildInputs = with pkgs; [
    cmake pkg-config
  ];

  buildPhase = ''
    mkdir build
    cd build
    cmake .. -DCMAKE_CXX_COMPILER=clang++
    cmake --build .
  '';
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209810
