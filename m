From: "Zombiefleischer" <Zombiefleischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libx52: Saitek X52 Joystick driver
Date: Fri, 05 Jul 2024 19:05:39 +0000
Message-ID: <146396.c2211301935@nixpkgs.nixlore.dev>
In-Reply-To: <146396@nixpkgs.nixlore.dev>
References: <146396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146396#issuecomment-2211301935
X-GitHub-Login: Zombiefleischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to get a mkDerivation working (it doesn't, and I'm very new to this). This is my work so far:
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  automake,
  autoconf,
  gettext,
  hidapi,
  libtool,
  libusb1,
  libevdev,
  pkg-config,
  python3,
  git,
}:
stdenv.mkDerivation rec {
  pname = "libx52";
  version = "0.3.2"; # You can set the appropriate version here

  src = fetchFromGitHub {
    owner = "nirenjan";
    repo = "libx52";
    rev = "v${version}";
    sha256 = "0lmf73cnv6gn86s9xk6brlnsf5zvjsyks8hkdjynlvqx8mjzfbf5"; # Update with the correct sha256
  };

  nativeBuildInputs = [automake autoconf libtool pkg-config python3 gettext git];
  buildInputs = [libusb1 hidapi libevdev];

  configurePhase = ''
    ./autogen.sh
    ./configure --prefix=$out --localstatedir=/var --sysconfdir=/etc
  '';

  buildPhase = ''
    make
  '';

  installPhase = ''
    make install
  '';

  meta = with lib; {
    description = "Library for interfacing with the Saitek X52 Flight Control System";
    homepage = "https://github.com/nirenjan/libx52";
    license = pkgs.lib.licenses.gpl3;
    maintainers = with pkgs.lib.maintainers; [maintainers.yourself];
  };
}
```
I'm getting
`error: function 'anonymous lambda' called with unexpected argument 'system'`

I tried a nix-shell
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.automake
    pkgs.autoconf
    pkgs.gettext
    pkgs.hidapi
    pkgs.libtool
    pkgs.libusb1
    pkgs.libevdev
    pkgs.pkg-config
    pkgs.python3
    pkgs.git
  ];

  shellHook = ''
    git clone https://github.com/nirenjan/libx52.git
    cd libx52

    install_dir=$(mktemp -d)
    export PATH=$install_dir/bin:$PATH
    export LD_LIBRARY_PATH=$install_dir/lib:$LD_LIBRARY_PATH
    epxort PKG_CONFIG_PATH=$install_dir/lib/pkgconfig:$PKG_CONFIG_PATH

    ./autogen.sh
    ./configure --prefix=$install_dir --localstatedir=/var --sysconfdir=/etc
    make
    make install

    echo "Installation completed. The binaries and libraries are installed in $install_dir"
  '';
}
```
And it goes well until this:
```
 /nix/store/i7qhgc0bs725qw3wdanznfkdna4z2ns2-coreutils-9.5/bin/mkdir -p '/nix/store/ncpzg5dklh1qvhj8lrdwx36hwlxl0ry1-systemd-minimal-libs-255.6/lib/systemd/system'
/nix/store/i7qhgc0bs725qw3wdanznfkdna4z2ns2-coreutils-9.5/bin/mkdir: cannot create directory ‘/nix/store/ncpzg5dklh1qvhj8lrdwx36hwlxl0ry1-systemd-minimal-libs-255.6/lib/systemd’: Read-only file system
make[3]: *** [Makefile:2878: install-systemdsystemunitDATA] Error 1
make[3]: Leaving directory '/home/zombiefleischer/libx52/libx52'
make[2]: *** [Makefile:3495: install-am] Error 2
make[2]: Leaving directory '/home/zombiefleischer/libx52/libx52'
make[1]: *** [Makefile:2968: install-recursive] Error 1
make[1]: Leaving directory '/home/zombiefleischer/libx52/libx52'
make: *** [Makefile:3488: install] Error 2
```
So I'm a bit out of my breath. Some help would be very appreciated.
