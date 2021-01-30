From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libreswan: 3.32 -> 4.1 [DRAFT for others to pick up]
Date: Sat, 30 Jan 2021 16:03:19 +0000
Message-ID: <111320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111320
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A new major version of libreswan has been released.

###### Things done

I fixed some of the problems, but not using libreswan myself I lost tuits when encountering the following problem:
```
../OBJ.linux.x86_64/configs/block -> /nix/store/lvpqg6bqgvpm4ngz47wpwx7khlxj4j58-libreswan-4.1/etc/ipsec.d/policies/block
../OBJ.linux.x86_64/configs/portexcludes.conf -> /nix/store/lvpqg6bqgvpm4ngz47wpwx7khlxj4j58-libreswan-4.1/etc/ipsec.d/policies/portexcludes.conf
mkdir: cannot create directory '/etc/pam.d/': Permission denied
install: cannot create regular file '/etc/pam.d/pluto': No such file or directory
make[2]: *** [Makefile:48: local-install-base] Error 1
make[1]: *** [../mk/targets.mk:73: install-base] Error 2
make[1]: Leaving directory '/build/libreswan-4.1/configs'
make: *** [/build/libreswan-4.1/mk/targets.mk:73: recursive-install-base] Error 2
builder for '/nix/store/i0rfjis0dryp57ibyk4z1h02yg5c0hv7-libreswan-4.1.drv' failed with exit code 2
error: build of '/nix/store/i0rfjis0dryp57ibyk4z1h02yg5c0hv7-libreswan-4.1.drv' failed
```
This is probably not too hard to fix, but I don't have the time for that.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111320
base-commit: 5ba632a55a19145593ad55ba14d1c96867ab8109
