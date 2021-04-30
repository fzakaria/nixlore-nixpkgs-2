From: "twoolie" <twoolie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rich: make `ipywidgets` dependency optional
Date: Fri, 30 Apr 2021 07:42:29 +0000
Message-ID: <121243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121243
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`ipywidgets` is used only in a single function for novelty value, and is not required 99.9% of the time, but pulls in a massive dependency closure from IPython. 

The function in question detects whether ipywidgets is importable and falls back to regular output.

    # Before: 
    $ nix path-info -S /nix/store/zyw068w4cvkgvdmjpr4i6ihvkc05mn1s-python3.8-rich-9.13.0 -h          
    /nix/store/zyw068w4cvkgvdmjpr4i6ihvkc05mn1s-python3.8-rich-9.13.0	 203.2M

    #After:
    $ nix path-info -S /nix/store/san5g1xh6hpj23szk7xlmsf8jvmmivqq-python3.8-rich-9.13.0 -h
    /nix/store/san5g1xh6hpj23szk7xlmsf8jvmmivqq-python3.8-rich-9.13.0	 107.3M

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121243
base-commit: acd5e6707e93c6b0928c96bc43057e91fa0bcee0
