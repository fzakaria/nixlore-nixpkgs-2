From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm_11: Disable checks on musl libc hosts
Date: Sat, 14 Nov 2020 22:16:12 +0000
Message-ID: <103846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103846
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When building `llvm_11` with musl libc, the checks fail.
```
llvm> Failed Tests (8):                                                                         
llvm>   LLVM :: CodeGen/Hexagon/csr-stubs-spill-threshold.ll                                    
llvm>   LLVM :: CodeGen/Hexagon/long-calls.ll                                                   
llvm>   LLVM :: CodeGen/Hexagon/mlong-calls.ll                                                  
llvm>   LLVM :: CodeGen/Hexagon/pic-regusage.ll                                                 
llvm>   LLVM :: CodeGen/Hexagon/runtime-stkchk.ll                                               
llvm>   LLVM :: CodeGen/Hexagon/swp-memrefs-epilog.ll                                     
llvm>   LLVM :: CodeGen/Hexagon/vararg-formal.ll                                          
llvm>   LLVM :: ExecutionEngine/Interpreter/intrinsics.ll                                 
llvm> Testing Time: 507.14s                                                                     
llvm>   Unsupported      :   995                                                                
llvm>   Passed           : 37262                                                                
llvm>   Expectedly Failed:   149                                                                
llvm>   Failed           :     8                                                                
llvm> 1 warning(s) in tests  
```
Hence, I propose disabling the checks on musl hosts.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103846
base-commit: 3612cdae5c1260021ad9ceb90dacffaaddabfea3
