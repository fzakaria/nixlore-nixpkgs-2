From: "ewwhash" <ewwhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: SiriKali
Date: Sun, 09 Apr 2023 04:11:31 +0000
Message-ID: <214950.c1501035528@nixpkgs.nixlore.dev>
In-Reply-To: <214950@nixpkgs.nixlore.dev>
References: <214950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214950#issuecomment-1501035528
X-GitHub-Login: ewwhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrote a simple derivation for it :d
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation rec {
  version = "1.5.0";
  name = "Sirikali-${version}";

  src = pkgs.fetchurl {
    url = "https://github.com/mhogomchungu/sirikali/archive/refs/tags/${version}.tar.gz";
    sha256 = "sha256-oW9P5kKCCC2SUDgtbIivmVVfYAPbVz40r7aprbofO6I=";
  };

  patches = [
  (pkgs.fetchpatch {
    name = "hardcoded-backends.patch";
    url = "https://gist.githubusercontent.com/Chebuya/1a5b81a456bcd551b993b99bb39c8fdb/raw/0d250f357e8407f0bc04142932605538179cf6f5/patch.diff";
    sha256 = "sha256-eM88XgG6NeD627H+rerARKxKpBoTzZYGg6GUJJTc6+w=";
    })
  ];

  cmakeFlags = [
    "-DCMAKE_C_COMPILER=${pkgs.gcc}/bin/gcc -DCMAKE_CXX_COMPILER=${pkgs.gcc}/bin/g++ -DQT5=true -DCMAKE_BUILD_TYPE=RELEASE"
  ];

  desktopItems = [
    (pkgs.makeDesktopItem {
      name = name;
      desktopName = "Sirikali";
      genericName = "Encryption";
      exec = "sirikali";
      icon = "sirikali";
      comment = "A Qt/C++ GUI front end to sshfs, ecryptfs-simple, cryfs, gocryptfs, securefs, fscrypt and encfs";
      categories = [ "Utility" ];
    })
  ];

  buildInputs = [ pkgs.qt5.qtbase pkgs.gcc pkgs.cmake pkgs.libgcrypt ];
  nativeBuildInputs = [ pkgs.qt5.wrapQtAppsHook ];

  meta = with pkgs.lib; {
    homepage = https://mhogomchungu.github.io/sirikali/;
    description = "A Qt/C++ GUI front end to sshfs, ecryptfs-simple, cryfs, gocryptfs, securefs, fscrypt and encfs";
    license = licenses.gpl2Plus;
    platforms = platforms.linux;
    maintainers = [ "Chebuya" ];
  };
}
```
