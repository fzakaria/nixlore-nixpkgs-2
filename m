From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build EBPF module for opensnitch, at present selecting the ebpf monitor method fails.
Date: Wed, 03 May 2023 02:33:00 +0000
Message-ID: <227294.c1532385106@nixpkgs.nixlore.dev>
In-Reply-To: <227294@nixpkgs.nixlore.dev>
References: <227294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227294#issuecomment-1532385106
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The below now builds with ```nix build -L .#linuxPackages_zen.opensnitch-ebpf``` and ```nix build -L .#linuxPackages.opensnitch-ebpf``` after being added to pkgs/top-level/linux-kernels.nix. I tried a few other newer kernel versions as well.

This should mean that the config option in the nixos module for opensnitch should in theory be able to install the package with the ```boot.extraModulePackages = config.boot.kernelPackages.opensnitch-ebpf;``` option set in the configuration, although I have not yet tried importing this local nixpkgs source into my flake to actually test it.

At this point I think the ebpf procmon option in the service module can conditionally set config.boot.extraModulePackages, and perhaps use environment.etc to link it to the correct path

We could certainly open an issue with the maintainer of Opensnitch to add a flag for the daemon which would allow specifying a path to the ebpf file, which could then just be set to the store path in the future. I might try to do that this week, since the docs state that the /etc path will be removed in the future from the code. I have checked the release notes from the 1.6.0 release candidates, and the new preferred path will be ` /usr/lib/opensnitchd/ebpf/ ` but it does look for now like the /etc path is being retained for the foreseeable future as a fallback: https://github.com/evilsocket/opensnitch/commit/474a6373cf890ad5781eb1c1c9c2c3e2e9a0a40c

```nix
{ lib
, kernel
, pkgs
, stdenv
, fetchFromGitHub
, pkg-config
, clang-tools
, llvmPackages
, libllvm
, elfutils
, flex
, bison
, libressl
, bc
, rsync
, python3
, which
, zlib
, ...
}:


stdenv.mkDerivation rec {
  pname = "opensnitch_ebpf";
  version = "1.5.2-bump-${kernel.version}";

  srcs = [
    kernel.src
    (pkgs.opensnitch.src.overrideAttrs (old: { name = "opensnitch-source"; }))
  ];

  sourceRoot = ".";

  nativeBuildInputs = [
    pkg-config
    clang-tools
    llvmPackages.clang
    libllvm # llvm-strip
    elfutils
    flex
    bison
    libressl
    bc
    rsync
    python3
    which
    zlib
  ];

  #https://aur.archlinux.org/cgit/aur.git/?h=opensnitch-ebpf-module-git
  #docs in the repo for patching/building aren't 100 percent up to date

  patchPhase = ''
    runHook prePatch
    substituteInPlace ${kernel.name}/tools/lib/bpf/bpf_helpers.h \
      --replace 'struct bpf_map_def' 'struct bpf_map_defold'
    substituteInPlace opensnitch-source/ebpf_prog/Makefile \
      --replace '/bin/rm' 'rm'
      runHook postPatch
  '';

  configurePhase = ''
    runHook preConfigure
    ebpf="opensnitch-source/ebpf_prog"
    cp $ebpf/opensnitch*.c $ebpf/common*.h $ebpf/Makefile ${kernel.name}/samples/bpf
    patchShebangs .
    cd ${kernel.name}
    ( set +o pipefail; yes "" | make oldconfig )
    make prepare
    runHook postConfigure
  '';

  buildPhase = ''
    runHook preBuild
    make headers_install
    cd samples/bpf && make
    objdump -h opensnitch*.o
    llvm-strip -g opensnitch*.o
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/etc/opensnitchd
    install -Dm644 opensnitch.o $out/etc/opensnitchd/
    runHook postInstall
  '';
}
