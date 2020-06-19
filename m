From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coredns: 1.6.9 -> 1.7.0
Date: Fri, 19 Jun 2020 13:03:48 +0000
Message-ID: <91101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91101
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New release of CoreDNS.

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
[matt@servnerr-3:~/src/nixpkgs]$ nix-build -A coredns                                                                                                                                                              
these derivations will be built:                                                                         
  /nix/store/6ffyv6xppzv3r28rg6qgnigv8y5sj2b8-coredns-1.7.0.drv                                                                                                                                                    
building '/nix/store/6ffyv6xppzv3r28rg6qgnigv8y5sj2b8-coredns-1.7.0.drv'...                              
unpacking sources                                                                                        
unpacking source archive /nix/store/cyrz9xwapbydl1iih0p9wb6f7lyfvkqm-source 
...
shrinking RPATHs of ELF executables and libraries in /nix/store/dwrbgxy17b0nh3l4qk5lc7dz9a93r960-coredns-1.7.0
shrinking /nix/store/dwrbgxy17b0nh3l4qk5lc7dz9a93r960-coredns-1.7.0/bin/coredns
strip is /nix/store/bh3r88sv8wckwmfyhjxbqmxcha0hrm8h-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dwrbgxy17b0nh3l4qk5lc7dz9a93r960-coredns-1.7.0/bin
patching script interpreter paths in /nix/store/dwrbgxy17b0nh3l4qk5lc7dz9a93r960-coredns-1.7.0
checking for references to /build/ in /nix/store/dwrbgxy17b0nh3l4qk5lc7dz9a93r960-coredns-1.7.0...
/nix/store/dwrbgxy17b0nh3l4qk5lc7dz9a93r960-coredns-1.7.0

[matt@servnerr-3:~/src/nixpkgs]$ ./result/bin/coredns -version
CoreDNS-1.7.0
linux/amd64, go1.14.4,
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91101
base-commit: c87f619edd88c8f88134aaa821f1da73794b766f
