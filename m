From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] corerad: 0.2.4 -> 0.2.5
Date: Fri, 22 May 2020 21:43:53 +0000
Message-ID: <88632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88632
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New beta release of CoreRAD, removal of in-tree vendor directory.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Built and tested on NixOS:
```
[matt@servnerr-3:~/src/nixpkgs]$ nix-build -A corerad                
these derivations will be built:                                                                 
  /nix/store/4ll04g86abqs54lrlxyzjq47qi1d93wj-corerad-0.2.5.drv                                                                                                                                    
building '/nix/store/4ll04g86abqs54lrlxyzjq47qi1d93wj-corerad-0.2.5.drv'...                      
unpacking sources       
...
[matt@servnerr-3:~/src/nixpkgs]$ ./result/bin/corerad -h
CoreRAD v0.2.5 BETA (2020-05-22)
flags:                                                                                           
  -c string                                                                                      
        path to configuration file (default "corerad.toml")
  -init                                    
        write out a default configuration file to "corerad.toml" and exit
```
I have also removed the `deleteVendor` directive which was added in https://github.com/NixOS/nixpkgs/pull/86376 because we no longer have a vendor directory in the CoreRAD tree. I understand the new buildGoModule behavior is to assemble its own using Go modules, so I believe this change is correct.

/cc @c00w @jonringer @marsam

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88632
base-commit: 6f5730f732a4bb344fb2ee4690ffe6cbf894fdc9
