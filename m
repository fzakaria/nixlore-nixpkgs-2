From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] eukleides: specify texlive dependencies instead of buildInputs
Date: Sun, 16 May 2021 12:40:12 +0000
Message-ID: <123242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123242
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The use of `texLive` as build input was suspicious, and it turns out it is not right. If the user is calling e.g. `euktopdf`, it is always in the context of the user compiling a tex file, so `euktopdf` should call the user's version, not its own copy. Also the default value of `texLive` did not include the necessary dependencies, so it would not work anyway.

~`eukleides` is still partly broken, for instance `epstopdf` must be called with an extra option after recent changes in TeX Live. It would be a good idea to report this upstream.~

Edit: the PR includes a few bug fixes, one of which to be reported upstream.

@SFrijters I am submitting this as a draft, do you think you can improve it, and maybe do some testing? I don't use this myself. You may have a better idea of how the package should be used.

Cc @peti

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123242
base-commit: 7c2d15627a3012c5e5af1d1664a53599687cf1d1
