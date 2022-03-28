From: "jasonrm" <jasonrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent `Killed: 9` with rust on M1 Mac
Date: Mon, 28 Mar 2022 17:16:00 +0000
Message-ID: <162795.c1080930085@nixpkgs.nixlore.dev>
In-Reply-To: <162795@nixpkgs.nixlore.dev>
References: <162795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162795#issuecomment-1080930085
X-GitHub-Login: jasonrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie you might try updating your nix channels. I has similar issues with MacOS killing cargo cbuild due to code signing issues on the nixos-21.11 channel, but a more recent unstable worked.

Unfortunately I couldn't get an example to fail with the `nixpkgs-22.05pre358510.d34f7085a90` channel you are using, but updating might be worth a try.

  test default.nix```nix
  let
    bootstrap = import <nixpkgs> { };
    stable = import
      (bootstrap.fetchFromGitHub {
        owner = "NixOS";
        repo = "nixpkgs";
        # latest nixos-21.11 from https://channels.nix.gsc.io/nixos-21.11/history
        rev = "d89f18a17e51532ed5f4d45297b0ddf11e46b9c8";
        sha256 = "sha256-CbXZkiVTA0ByV/yncFHCAGIa/AfcSb0cjqzEa56rO+Y=";
        # sha256 = bootstrap.lib.fakeSha256;
      })
      { };
    unstable = import
      (bootstrap.fetchFromGitHub {
        owner = "NixOS";
        repo = "nixpkgs";
        # latest nixpkgs-unstable from https://channels.nix.gsc.io/nixpkgs-unstable/history
        rev = "30d3d79b7d3607d56546dd2a6b49e156ba0ec634";
        sha256 = "sha256-Ctij+dOi0ZZIfX5eMhgwugfvB+WZSrvVNAyAuANOsnQ=";
        # sha256 = bootstrap.lib.fakeSha256;
      })
      { };
    old-unstable = import
      (bootstrap.fetchFromGitHub {
        owner = "NixOS";
        repo = "nixpkgs";
        # latest nixpkgs-unstable from https://channels.nix.gsc.io/nixpkgs-unstable/history
        rev = "d34f7085a90431b36547226735905f0bb69cbafa";
        sha256 = "sha256-QqsfaWnJB4OT1ngvNnI3+dI3ByURgYNeC9vRq3AyfKw=";
        # sha256 = bootstrap.lib.fakeSha256;
      })
      { };

    mkExample = pkgs: pkgs.callPackage "${stable.path}/pkgs/tools/video/rav1e/default.nix" {};
  in
  {
    stable = mkExample stable;
    unstable = mkExample unstable;
    old-unstable = mkExample old-unstable;
  }
  ```
  ```
  ❯ nix-build -A old-unstable
  /nix/store/5wf8jyxc2bv6b226926x15cffizpn69s-rav1e-0.4.1

  ❯ nix-build -A unstable
  /nix/store/jlh463m86ij3v27nr0qyy60p7r0gn29x-rav1e-0.4.1

  ❯ nix-build -A stable
  # fails
  ```
  nix build log```
    ❯ nix log /nix/store/100cwmf9s70bsys8i44s0m3vmwsjc6kr-rav1e-0.4.1.drv | cat
    @nix { "action": "setPhase", "phase": "unpackPhase" }
    unpacking sources
    unpacking source archive /nix/store/4wy9h45nmp4gaz6ag47k5p7ckmns1vfn-rav1e-0.4.1.tar.gz
    source root is rav1e-0.4.1.tar.gz
    Executing cargoSetupPostUnpackHook
    unpacking source archive /nix/store/7493flr50r8v22s3n487lyxzh21d9yfr-rav1e-0.4.1-vendor.tar.gz
    Finished cargoSetupPostUnpackHook
    @nix { "action": "setPhase", "phase": "patchPhase" }
    patching sources
    Executing cargoSetupPostPatchHook
    Validating consistency between /private/tmp/nix-build-rav1e-0.4.1.drv-0/rav1e-0.4.1.tar.gz//Cargo.lock and /private/tmp/nix-build-rav1e-0.4.1.drv-0/rav1e-0.4.1-vendor.tar.gz/Cargo.lock
    Finished cargoSetupPostPatchHook
    @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
    updateAutotoolsGnuConfigScriptsPhase
    @nix { "action": "setPhase", "phase": "configurePhase" }
    configuring
    @nix { "action": "setPhase", "phase": "buildPhase" }
    building
    Executing cargoBuildHook
    ++ env CC_aarch64-apple-darwin=/nix/store/c2zmgzjaz0zf30in2fqr4qhzypc148kl-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/c2zmgzjaz0zf30in2fqr4qhzypc148kl-clang-wrapper-11.1.0/bin/c++ CC_aarch64-apple-darwin=/nix/store/c2zmgzjaz0zf30in2fqr4qhzypc148kl-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/c2zmgzjaz0zf30in2fqr4qhzypc148kl-clang-wrapper-11.1.0/bin/c++ cargo build -j 20 --target aarch64-apple-darwin --frozen --release
       Compiling autocfg v1.0.1
       Compiling libc v0.2.92

       <snip>

       Compiling thiserror v1.0.24
       Compiling v_frame v0.2.1
       Compiling av-metrics v0.6.2
    warning: unused attribute `allow`
       --> src/context/partition_unit.rs:462:5
        |
    462 |     #[allow(dead_code)]
        |     ^^^^^^^^^^^^^^^^^^^
        |
        = note: `#[warn(unused_attributes)]` on by default
    note: the built-in attribute `allow` will be ignored, since it's applied to the macro invocation `assert`
       --> src/context/partition_unit.rs:463:5
        |
    463 |     assert!(bsize.is_sqr());
        |     ^^^^^^

    warning: `#[macro_use]` only has an effect on `extern crate` and modules
       --> src/context/cdf_context.rs:464:1
        |
    464 | #[macro_use]
        | ^^^^^^^^^^^^

    warning: `rav1e` (lib) generated 2 warnings
        Finished release [optimized + debuginfo] target(s) in 26.14s
    /nix/store/g307yhp2l4i43l9zz0fc120m37c123yc-stdenv-darwin/setup: line 95: 26970 Killed: 9               cargo cbuild --release --frozen --prefix=/nix/store/1rcl2xvngzzv89j5wrhscdkzypjk2brn-rav1e-0.4.1 --target aarch64-apple-darwin
  ```
  MacOS Crash Report```
    -------------------------------------
    Translated Report (Full Report Below)
    -------------------------------------

    Incident Identifier: 49FC5CD0-CAA4-44DD-B291-A298B0C73763
    CrashReporter Key:   07DB2E62-1362-CDA7-09E4-3330BC346916
    Hardware Model:      Mac13,2
    Process:             cargo-cbuild [79411]
    Path:                /Volumes/VOLUME/*/cargo-cbuild
    Identifier:          cargo-cbuild
    Version:             ???
    Code Type:           ARM-64 (Native)
    Role:                Unspecified
    Parent Process:      bash [78082]
    Coalition:           org.nixos.nix-daemon [5202]
    Responsible Process: nix [19123]

    Date/Time:           2022-03-26 18:07:09.3915 -0700
    Launch Time:         2022-03-26 18:07:09.3711 -0700
    OS Version:          macOS 12.3 (21E230)
    Release Type:        User
    Report Version:      104

    Exception Type:  EXC_BAD_ACCESS (SIGKILL (Code Signature Invalid))
    Exception Subtype: UNKNOWN_0x32 at 0x0000000104730000
    Exception Codes: 0x0000000000000032, 0x0000000104730000
    VM Region Info: 0x104730000 is in 0x104730000-0x1050b8000;  bytes after start: 0  bytes before end: 9994239
          REGION TYPE                    START - END         [ VSIZE] PRT/MAX SHRMOD  REGION DETAIL
          UNUSED SPACE AT START
    --->  mapped file                 104730000-1050b8000    [ 9760K] r-x/r-x SM=COW  ...ct_id=5fed3b7
          mapped file                 1050b8000-105130000    [  480K] rw-/rw- SM=COW  ...ct_id=5fed3b7
    Exception Note:  EXC_CORPSE_NOTIFY
    Termination Reason: CODESIGNING 2 

    Highlighted by Thread:  0

    Backtrace not available

    No thread state (register information) available

    Binary Images:
                   0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???

    Error Formulating Crash Report:
    _dyld_process_info_create failed with 6
    dyld_process_snapshot_get_shared_cache failed
    Failed to create CSSymbolicatorRef - corpse still valid ¯\_(ツ)_/¯
    thread_get_state(PAGEIN) returned 0x10000003: (ipc/send) invalid destination port
    thread_get_state(EXCEPTION) returned 0x10000003: (ipc/send) invalid destination port
    thread_get_state(FLAVOR) returned 0x10000003: (ipc/send) invalid destination port
  ```
  Versions```
❯ nix --version
nix (Nix) 2.6.0

❯ sw_vers
ProductName:    macOS
ProductVersion: 12.3
BuildVersion:   21E230

❯ nix-daemon --version
nix-daemon (Nix) 2.6.0

❯ nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/master.tar.gz
nixpkgs https://github.com/NixOS/nixpkgs/archive/98bb5b77c8c6666824a4c13d23befa1e07210ef1.tar.gz

❯ sudo -i nix-channel --list
nixpkgs https://github.com/NixOS/nixpkgs/archive/98bb5b77c8c6666824a4c13d23befa1e07210ef1.tar.gz

  ```
98bb5b7 is an older [nixos-unstable]( https://channels.nix.gsc.io/nixos-unstable/history). Why 98bb5b7? Because newer broke something else, lol (due to a different issue, maybe https://github.com/NixOS/nixpkgs/issues/160876)
