From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] corerad: 0.2.5 -> 0.2.6
Date: Sat, 06 Jun 2020 21:07:02 +0000
Message-ID: <89699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89699
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New beta release of CoreRAD.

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
  /nix/store/718isyyijgs2awmk8m53jznw1x87w55s-corerad-0.2.6.drv                                
building '/nix/store/718isyyijgs2awmk8m53jznw1x87w55s-corerad-0.2.6.drv'...                    
unpacking sources                                                                              
unpacking source archive /nix/store/mw79f4c0cn1b196g359qblq4z26vy7qi-source
...
stripping (with command strip and flags -S) in /nix/store/d2rv2galqiiwj0phrsfvjp372js4m64l-core
rad-0.2.6/bin                                                                                  
patching script interpreter paths in /nix/store/d2rv2galqiiwj0phrsfvjp372js4m64l-corerad-0.2.6 
checking for references to /build/ in /nix/store/d2rv2galqiiwj0phrsfvjp372js4m64l-corerad-0.2.6
...                                                                                            
/nix/store/d2rv2galqiiwj0phrsfvjp372js4m64l-corerad-0.2.6                                      

[matt@servnerr-3:~/src/nixpkgs]$ ./result/bin/corerad -h
CoreRAD v0.2.6 BETA (2020-06-06)
flags:
  -c string
        path to configuration file (default "corerad.toml")
  -init
        write out a default configuration file to "corerad.toml" and exit
```
/cc @jonringer @marsam

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89699
base-commit: d2ed1f4fad89b79085ebd5699f11ae6567040b9b
