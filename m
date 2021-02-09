From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] just: 0.8.3 -> 0.8.4
Date: Tue, 09 Feb 2021 09:58:33 +0000
Message-ID: <112496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112496
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@xrelkd

- 0.8.3 -> 0.8.4
- use new installShellCompletion style

Structure before:
```
 result ⇒ /nix/store/lswqbqf9kzfvnkhk76kamz83pxm9pmfv-just-0.8.4
├──  bin
│  └──  just
└──  share
   ├──  bash-completion
   │  └──  completions
   │     └──  just.bash
   ├──  fish
   │  └──  vendor_completions.d
   │     └──  just.fish
   ├──  man
   │  └──  man1
   │     └──  just.1.gz
   └──  zsh
      └──  site-functions
         └──  _just
```
After:
```
 result ⇒ /nix/store/l0h01k0rfvn3fybnic1q6g779l63w2yk-just-0.8.4
├──  bin
│  └──  just
└──  share
   ├──  bash-completion
   │  └──  completions
   │     └──  just.bash
   ├──  fish
   │  └──  vendor_completions.d
   │     └──  just.fish
   ├──  man
   │  └──  man1
   │     └──  just.1.gz
   └──  zsh
      └──  site-functions
         └──  _just
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS (x86_64)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112496
base-commit: 648d5623ba2a398b99b50913153859373cbe0bd6
