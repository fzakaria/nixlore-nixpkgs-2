From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on RISC-V
Date: Sun, 27 Dec 2020 22:21:31 +0000
Message-ID: <101651.c751522782@nixpkgs.nixlore.dev>
In-Reply-To: <101651@nixpkgs.nixlore.dev>
References: <101651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-751522782
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I misunderstood. Of course building natively is not possible without the bootstrap binaries.

When I attempted to build the bootstrap tools myself from x86_64, I got:
```
cycle detected in the references of '/nix/store/76vjw1asqssgf82vixbay8qfrp6yzvba-gcc-debug-9.3.0-riscv64-unknown-linux-gnu' from '/nix/store/dwsnp73ml283ckjs3fqncrq544ii6k4c-gcc-debug-9.3.0-riscv64-unknown-linux-gnu-lib'
```

Looking at the store paths, indeed I see libraries in the `lib` output depending on `out`:
```
$ strings /nix/store/dwsnp73ml283ckjs3fqncrq544ii6k4c-gcc-debug-9.3.0-riscv64-unknown-linux-gnu-lib/lib/* | grep 76vjw1asqssgf82vixbay8qfrp6yzvba
GNU C++17 9.3.0 -march=rv64gc -mabi=lp64d -g -g -O2 -O2 -O2 -std=gnu++17 -fstack-protector-strong -fno-strict-overflow -ffunction-sections -fdata-sections -frandom-seed=cow-string-inst.lo -fimplicit-templates -fPIC -frandom-seed=76vjw1asqssgf82vixbay8qfrp6yzvba-gcc-debug-9.3.0-riscv64-unknown-linux-gnu --param ssp-buffer-size=4
[...]
```

Those strings are coming from the `.debug_str` sections in the resulting libraries, so it should be safe to remove them without actually affecting the behavior.  The same thing occurs for `bootstrap-tools` itself, which contains `-frandom-seed` references to `gcc` (`bootGCC`) and `glibc`:

```
GNU C17 9.3.0 -march=rv64gc -mabi=lp64d -g -g -O2 -O2 -O2 -fstack-protector-strong -fno-strict-overflow -fPIC -frandom-seed=9h9l9dr78k9blqqq47qp4hix80z3q02r-gcc-debug-9.3.0-riscv64-unknown-linux-gnu --param ssp-buffer-size=4
GNU C11 9.3.0 -march=rv64gc -mabi=lp64d -g -ggdb -O2 -std=gnu11 -fno-strict-overflow -fgnu89-inline -fmerge-all-constants -frounding-math -fno-stack-protector -fmath-errno -fPIC -ftls-model=initial-exec -frandom-seed=zfahziiglvgr2wbqw78l87hnnl9fzbwp-glibc-2.32-10-riscv64-unknown-linux-gnu
```

Unfortunately `nuke-refs` and `remove-references-to` don't work in such cases where the references don't contain the path to Nix store itself (otherwise other parts of the files may be damaged). So I did some quick hack and created a dirty copy of `remove-references-to`. Should we add the functionality to `remove-references-to` as a flag?

Afterwards, during the tests I encountered two problems:
- The linker could not find `crt1.o`. Looking at the script it seems like `-B` is added for `${bootstrapTools}` but not `${bootstrapTools}/lib`. I added the flag and the build continued. Please help me understand why only `-B${bootstrapTools}` is normally needed where `cc-wrapper` will add the `lib` directory as well.
- gnu-hello's autoconf emitted the `cannot guess build type` error which I solved by copying updated versions of `config.{sub,guess}` from `pkgs.gnu-config`.

Then I successfully cross-compiled `bootstrap-tools`.

My (very ugly) changes so far, which i have pushed to [my fork](https://github.com/zhaofengli/nixpkgs/tree/riscv-hacks):

- coreutils: Apply the SYS_getdents patch unconditionally
    - It's already merged upstream and riscv64 builds are also affected
- nix: Use boost17x for RISC-V support
- gcc/bootstrap-tools: Hacks to remove references to the compiler itself
- rust: Add support for riscv64
    - Platforms without G or C should be covered by `riscv64-embedded`

Edit: Remove part about prebuilt bootstrap-tools as now I know the reason for the `cannot find crt1.o` error.
