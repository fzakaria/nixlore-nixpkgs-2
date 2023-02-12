From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: xemu
Date: Sun, 12 Feb 2023 18:47:41 +0000
Message-ID: <214348.c1427104407@nixpkgs.nixlore.dev>
In-Reply-To: <214348@nixpkgs.nixlore.dev>
References: <214348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214348#issuecomment-1427104407
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to get this working, but I'm getting a link error. Here are both of my attempts:
```
{ stdenv
, fetchFromGitHub
, lib
, qemu

, libpcap
, libsamplerate
, python3
}:

(qemu.override (_: {
  guestAgentSupport = false;
  numaSupport = false;
  seccompSupport = false;
  alsaSupport = false;
  pulseSupport = false;
  sdlSupport = true;
  jackSupport = false;
  gtkSupport = true;
  vncSupport = false;
  smartcardSupport = false;
  spiceSupport = false;
  ncursesSupport = false;
  libiscsiSupport = false;
  tpmSupport = false;
  uringSupport = false;
  hostCpuTargets = [ "i386-softmmu" ];
})).overrideAttrs (new: old: rec {
  name = "xemu";
  version = "0.7.83";

  src = fetchFromGitHub {
    owner = "xemu-project";
    repo = name;
    rev = "d0d3e7b";
    fetchSubmodules = true;
    hash = "sha256-ryL7u2sKR5nBkKNUseit8iuep0Ga6R7TwVHh1F5OQoE=";
  };

  patches = [];

  buildInputs = old.buildInputs ++ [ libpcap libsamplerate python3.pkgs.pyyaml ];

  setOutputFlags = false;

  configureFlags = old.configureFlags ++ [
    "--enable-lto"
    "--disable-werror"
  ];

  preConfigure = ''
    chmod +x ./scripts/shaderinclude.pl
    patchShebangs . >/dev/null
    configureFlagsArray+=("--extra-cflags=-DXBOX=1 -Wno-error=redundant-decls")
  '';

  meta = with lib; {
    homepage = "https://xemu.app/";
    description = "Original xbox emulator";
    maintainers = with maintainers; [ ];
    license = qemu.meta.license;
  };
})
```
```
{ stdenv
, fetchFromGitHub
, lib
, qemu

, pkg-config
, python3
, ninja
, meson
, which
, perl

, glib
, gtk3
, libpcap
, openssl
, libepoxy
, libsamplerate
, SDL2
, SDL2_image
, mesa
, libdrm
, libGLU
, gettext
, vte
}:

stdenv.mkDerivation rec {
  name = "xemu";
  version = "0.7.83";

  src = fetchFromGitHub {
    owner = "xemu-project";
    repo = name;
    rev = "v${version}";
    fetchSubmodules = true;
    hash = "sha256-L6ax7u2PL1QpTmDFM8Os0Wwj3zFWXQXqM7AGqZql1F0=";
  };

  nativeBuildInputs = [ pkg-config python3 python3.pkgs.pyyaml ninja which meson perl ];

  buildInputs = [ glib gtk3 openssl mesa libepoxy libdrm libpcap libsamplerate SDL2 libGLU SDL2_image gettext vte ];

  separateDebugInfo = true;

  dontUseMesonConfigure = true;

  setOutputFlags = false;

  configureFlags = [
    "--disable-strip"
    "--meson=meson"
    "--extra-ldflags="
    "--target-list=i386-softmmu"
    "--enable-lto"
    "--disable-werror"
    "--enable-opengl"
  ];

  buildFlags = [ "qemu-system-i386" ];

  preConfigure = ''
    patchShebangs . >/dev/null
    configureFlagsArray+=("--extra-cflags=-DXBOX=1 -Wno-error=redundant-decls")
  '';

  preBuild = ''
    cd build
    substituteInPlace ./build.ninja --replace /usr/bin/env $(which env)
  '';

  postBuild = ''
    rm -rf dist
    mkdir -p dist
    cp build/qemu-system-i386 dist/xemu
    python3 ./scripts/gen-license.py > dist/LICENSE.txt
  '';

  installPhase = ''
    runHook preInstall

    cp -r dist $out
 
    runHook postInstall
  '';

  meta = with lib; {
    homepage = "https://xemu.app/";
    description = "Original xbox emulator";
    maintainers = with maintainers; [ ];
    license = qemu.meta.license;
  };
}
```
