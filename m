From: "PedroAntunes178" <PedroAntunes178@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fail to build RISC-V GNU Compiler Toolchain in NixOS;
Date: Thu, 08 Dec 2022 00:05:23 +0000
Message-ID: <205069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205069
X-GitHub-Login: PedroAntunes178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
- git clone git@github.com:PedroAntunes178/MyNixOS_conf.git
- cd riscv-gnu-toolchain
- nix-build default.nix  

### Build log
```
building
/bin/sh: /build/source/scripts/march-to-cpu-opt: not found
cd /build/source && \
flock `git rev-parse --git-dir`/config git submodule init /build/source/gcc/ && \
flock `git rev-parse --git-dir`/config git submodule update /build/source/gcc/
error: pathspec '/build/source/gcc/' did not match any file(s) known to git
make: *** [Makefile:282: /build/source/gcc/.git] Error 1
error: builder for '/nix/store/7jfli9kxq4fnhl3w57xq84qcy012wlyy-riscv-gnu-toolchain-2022.11.23.drv' failed with exit code 2;
       last 10 log lines:
       > config.status: creating Makefile
       > config.status: creating scripts/wrapper/awk/awk
       > config.status: creating scripts/wrapper/sed/sed
       > building
       > /bin/sh: /build/source/scripts/march-to-cpu-opt: not found
       > cd /build/source && \
       > flock `git rev-parse --git-dir`/config git submodule init /build/source/gcc/ && \
       > flock `git rev-parse --git-dir`/config git submodule update /build/source/gcc/
       > error: pathspec '/build/source/gcc/' did not match any file(s) known to git
       > make: *** [Makefile:282: /build/source/gcc/.git] Error 1
       For full logs, run 'nix log /nix/store/7jfli9kxq4fnhl3w57xq84qcy012wlyy-riscv-gnu-toolchain-2022.11.23.drv'.
```

### Additional context
The error occurs when `git submodule init /build/source/gcc` is executed explicitly or by the riscv-gnu-toolchain Makefile.
You can see the default.nix build script [here](https://github.com/PedroAntunes178/MyNixOS_conf/blob/main/riscv-gnu-toolchain/default.nix).

The build steps basically follow the steps explained in https://github.com/riscv-collab/riscv-gnu-toolchain to build the Newlib and the Linux cross-compiler. 

I am not interested in using Nix cross-compiling RISC-V tools.  Since, while trying to use them, I have had linker problems in my project that I did not have while using the riscv-gnu-toolchain. Furthermore, there were problems of compatibility when I started using NixOS. Also with the NixOS cross-compiling tools I tried to do `riscv64-none-elf-gcc -print-multi-lib` and there was no output.

Also, I started using Nix recently and moved to NixOS to force myself to learn Nix and the correct ways to use it. But to use it has my daily driver, having the riscv-gnu-toolchain is essential.

### Notify maintainers
I don't really know who to notify. Therefore, the people mention are because I think they could be able to help. 
If you know someone else who could help, please mention them.
Thank you.
@Madouura 
@NickCao
@shlevy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[pantunes@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11.632.e169cf5b3b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - channels(pantunes): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205069
