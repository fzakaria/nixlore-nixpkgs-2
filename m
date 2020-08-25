From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: fix /etc/ld-nix.so.preload sharing
Date: Tue, 25 Aug 2020 13:46:20 +0000
Message-ID: <96289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96289
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Untested by me yet (require too much rebuilds for my computer), but ready for reviews.

###### Motivation for this change
Sharing `/etc/ld-nix.so.preload` accross programs requiring different versions of `glibc` can break everything, including upgrading NixOS, as experienced there: https://discourse.nixos.org/t/nixos-rebuild-fails-because-bash-is-broken-dependency-issue-in-libpthread-so-0-undefined-symbol-nanosleep-nocancel/8494

For example, when using `environment.memoryAllocator.provider = "scudo"`, as done in `nixos/modules/profiles/hardened.nix`, one could get a `/etc/ld-nix.so.preload` loading `glibc-2.30`:
```
# cat /etc/ld-nix.so.preload
/nix/store/in0cn8csqlx9al9ih5xj5j7gkw11ladd-malloc-provider-scudo/lib/libclang_rt.scudo-x86_64.so

# ldd /nix/store/in0cn8csqlx9al9ih5xj5j7gkw11ladd-malloc-provider-scudo/lib/libclang_rt.scudo-x86_64.so
        linux-vdso.so.1 (0x0000694ebde48000)
        libgcc_s.so.1 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libgcc_s.so.1 (0x0000694ebd54d000)
        libc.so.6 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libc.so.6 (0x0000694ebd38e000)
        libdl.so.2 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libdl.so.2 (0x0000694ebd389000)
        librt.so.1 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/librt.so.1 (0x0000694ebd37f000)
        libpthread.so.0 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libpthread.so.0 (0x0000694ebd35e000)
        libstdc++.so.6 => /nix/store/rmn2n2sycqviyccnhg85zangw1qpidx0-gcc-9.3.0-lib/lib/libstdc++.so.6 (0x0000694ebd17d000)
        /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x0000694ebde49000)
        libm.so.6 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libm.so.6 (0x0000694ebd03b000)
```
And then a `nixos-rebuild switch` would break when upgrading to a NixOS version using a `bash` built with `glibc-2.31`:
```
$ /nix/store/6737cq9nvp4k5r70qcgf61004r0l2g3v-bash-4.4-p23/bin/bash
/nix/store/6737cq9nvp4k5r70qcgf61004r0l2g3v-bash-4.4-p23/bin/bash: symbol lookup error: /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libpthread.so.0: undefined symbol: __nanosleep_nocancel, version GLIBC_PRIVATE
```
###### Things done
- [X] Rename `/etc/ld-nix.so.preload` to `/etc/ld-nix.${pkgs.glibc.src.outputHash}.so.preload`
- [ ] Fix incoming `apparmor` profile in https://github.com/NixOS/nixpkgs/pull/93457 . This patch being likely to me merged before the broader `apparmor` one, I'll fix it in the `apparmor` one if the present one is merged.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96289
base-commit: 692a12e6eeabc295de82c275c8444aaf4a63ddb3
