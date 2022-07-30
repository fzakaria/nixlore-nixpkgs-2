From: "karthanistyr" <karthanistyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross compiling rustc-1.60.0 fails (build on x86_64, target aarch64, QEMU)
Date: Sat, 30 Jul 2022 11:52:28 +0000
Message-ID: <183956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183956
X-GitHub-Login: karthanistyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Trying to cross-compile a full aarch64 system on a x86_64 machine (arch linux set up as per https://nixos.wiki/wiki/NixOS_on_ARM#Compiling_through_QEMU)

Using this flake:
```
{
  inputs.nixpkgs.url = "nixpkgs/nixos-22.05";
  outputs = { self, nixpkgs }: rec {
    nixosConfigurations.rpi2 = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";
      modules = [
        "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-aarch64.nix"
        {
          nixpkgs.config.allowUnsupportedSystem = true;
          nixpkgs.crossSystem.system = "aarch64-linux";
          # ... extra configs as above
        }
      ];
    };
    images.rpi2 = nixosConfigurations.rpi2.config.system.build.sdImage;
  };
}
```
flake.lock
```
 karthanis@karth-dev-book ~/Documents/nixos/nixos-kiosk (git)-[main] % cat flake.lock
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1658985539,
        "narHash": "sha256-aRVZGndeuUct3S3T6vqOO64D9qY1F7qNTljd0zuwzak=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "174e938d593817f2eb5ae363684dea7c412eb96a",
        "type": "github"
      },
      "original": {
        "id": "nixpkgs",
        "ref": "nixos-22.05",
        "type": "indirect"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
and then `nix build .\#images.rpi2` (backslash is because zsh)

Console output:
```
karthanis@karth-dev-book ~/Documents/nixos/nixos-kiosk (git)-[main] % nix build .\#images.rpi2
warning: Git tree '/home/karthanis/Documents/nixos/nixos-kiosk' is dirty
trace: warning: system.stateVersion is not set, defaulting to 22.05. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
error: builder for '/nix/store/d0d9yl1p52dljdgd2qh9km01jdj2k8y1-rustc-1.60.0.drv' failed with exit code 2;
       last 10 log lines:
       >   --- stderr
       >
       >
       >   error occurred: Command "/nix/store/inscsxqv77lmn15hf5r4rvhxhfw5hj54-aarch64-unknown-linux-gnu-stage-final-gcc-wrapper-9.3.0/bin/aarch64-unknown-linux-gnu-c++" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-ffunction-sections" "-fdata-sections" "-fPIC" "-I/nix/store/jaa9y3a04r9vlcs0mpar9fbpvvsmia24-llvm-14.0.1-dev/include" "-std=c++14" "-fno-exceptions" "-D_GNU_SOURCE" "-D__STDC_CONSTANT_MACROS" "-D__STDC_FORMAT_MACROS" "-D__STDC_LIMIT_MACROS" "-DLLVM_COMPONENT_AARCH64" "-DLLVM_COMPONENT_AMDGPU" "-DLLVM_COMPONENT_ARM" "-DLLVM_COMPONENT_ASMPARSER" "-DLLVM_COMPONENT_AVR" "-DLLVM_COMPONENT_BITREADER" "-DLLVM_COMPONENT_BITWRITER" "-DLLVM_COMPONENT_BPF" "-DLLVM_COMPONENT_COVERAGE" "-DLLVM_COMPONENT_HEXAGON" "-DLLVM_COMPONENT_INSTRUMENTATION" "-DLLVM_COMPONENT_IPO" "-DLLVM_COMPONENT_LINKER" "-DLLVM_COMPONENT_LTO" "-DLLVM_COMPONENT_MIPS" "-DLLVM_COMPONENT_MSP430" "-DLLVM_COMPONENT_NVPTX" "-DLLVM_COMPONENT_POWERPC" "-DLLVM_COMPONENT_RISCV" "-DLLVM_COMPONENT_SPARC" "-DLLVM_COMPONENT_SYSTEMZ" "-DLLVM_COMPONENT_WEBASSEMBLY" "-DLLVM_COMPONENT_X86" "-DNDEBUG" "-o" "/build/rustc-1.60.0-src/build/aarch64-unknown-linux-gnu/stage0-rustc/aarch64-unknown-linux-gnu/release/build/rustc_llvm-68341dfed4fda773/out/llvm-wrapper/PassWrapper.o" "-c" "llvm-wrapper/PassWrapper.cpp" with args "aarch64-unknown-linux-gnu-c++" did not execute successfully (status code exit status: 1).
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
       > Build completed unsuccessfully in 0:32:16
       > make: *** [Makefile:12: all] Error 1
       For full logs, run 'nix log /nix/store/d0d9yl1p52dljdgd2qh9km01jdj2k8y1-rustc-1.60.0.drv'.
error: 1 dependencies of derivation '/nix/store/19h9s4fg9h7904g5vr9gbiq4xab3z3ny-make-initrd-ng-aarch64-unknown-linux-gnu-0.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9iwhpdaf35d2hby76kh2bxpzlfd9mnxk-spidermonkey-aarch64-unknown-linux-gnu-78.15.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gk7ff76d1hwj0k684k5skwdjm5ppcp94-polkit-aarch64-unknown-linux-gnu-0.120.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nhbbyc17v4rn6fzyfjspbl21dhpyyymz-unit-generate-shutdown-ramfs.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wqaw4wpgyvjzcknr5pkkdsvkzdqkk7mc-nixos-system-nixos-22.05.20220728.174e938.drv' failed to build
error: 1 dependencies of derivation '/nix/store/krhqnns0x2kknlmdighnkk3af68l0kr5-ext4-fs.img.zst-aarch64-unknown-linux-gnu.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7m3jh1kl9cv9gh0yy75cjwfsfzg195zq-nixos-sd-image-22.05.20220728.174e938-aarch64-linux.img-aarch64-unknown-linux-gnu.drv' failed to build
nix build .\#images.rpi2  41,38s user 36,70s system 0% cpu 9:05:59,76 total
```

### Build log
Output of `nix log /nix/store/d0d9yl1p52dljdgd2qh9km01jdj2k8y1-rustc-1.60.0.drv`
Gist: https://gist.github.com/karthanistyr/ae79df64ff783bfee26af0da7c2e7369

### Notify maintainers
@madjar  @cstrahan @globin @havvy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
karthanis@karth-dev-book ~/Documents/nixos/nixos-kiosk (git)-[main] % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(karthanis): `"nixpkgs-22.05"`
 - nixpkgs: `/home/karthanis/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183956
