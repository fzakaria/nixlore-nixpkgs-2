From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build EBPF module for opensnitch, at present selecting the ebpf monitor method fails.
Date: Thu, 20 Apr 2023 16:00:15 +0000
Message-ID: <227294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227294
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The opensnitch nixos module allows the selection of the process monitor method, and currently the most preferred option ebpf is listed as valid. When configured via the module option, the service fails back to the "proc" process monitor method, since it cannot find the opensnitch.o ebpf module which is required for it to funciton.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set services.opensnitch.settings.ProcMonitorMethod = "ebpf";
2. check the journal logs for the message "open /etc/opensnitchd/opensnitch.o: no such file or directory"

### Expected behavior
I would expect that if the "ebpf" ProcMonitorMethod is utilized as documented, that the module would be installed.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I have taken a stab at building the module based on the opensnitch source and my current kernel source. The module builds successfully and properly identifies kworker threads which the other methods cannot accomplish. For example, kernel wireguard is silently dropped by opensnitch unless ebpf is used. Below is what I have successfully building:

```nix
{ lib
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
}:

stdenv.mkDerivation rec {
  pname = "opensnitch_ebpf";
  version = "1.5.2";

  srcs = [
    (pkgs.opensnitch.src.overrideAttrs (old: { name = "opensnitch-src"; }))
    (pkgs.linuxPackages_zen.kernel.src.overrideAttrs (old: { name = "kernel-src"; }))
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
    substituteInPlace kernel-src/tools/lib/bpf/bpf_helpers.h \
      --replace 'struct bpf_map_def' 'struct bpf_map_defold'
    substituteInPlace opensnitch-src/ebpf_prog/Makefile \
      --replace '/bin/rm' 'rm'
      runHook postPatch
  '';

  configurePhase = ''
    runHook preConfigure
    ebpf="opensnitch-src/ebpf_prog"
    cp $ebpf/opensnitch*.c $ebpf/common*.h $ebpf/Makefile kernel-src/samples/bpf
    patchShebangs .
    cd kernel-src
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
```

### Notify maintainers

@onny @raboof @zowoq @pennae 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-zen2, NixOS, 22.11 (Raccoon), 22.11.20230417.cd749f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227294
