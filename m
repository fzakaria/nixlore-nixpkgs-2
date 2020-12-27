From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mdctags: init at unstable-2020-06-11
Date: Sun, 27 Dec 2020 17:35:41 +0000
Message-ID: <107738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107738
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This creates a package for [mdctags], a ctags generator for markdown files.

[mdctags]: https://github.com/wsdjeg/mdctags.rs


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


###### How to test

test.md:
```md
# Some big title

## Some other title
```

```sh
nix-build -A mdctags && ./result/bin/mdctags test.md
```

This extracts ctags:
```
!_...
Some big title	/home/kea/src/nixpkgs/test.md	/^# Some big title$/;"	a	line:1	
Some other title	/home/kea/src/nixpkgs/test.md	/^## Some other title$/;"	b	line:3	h1:Some big title
```

The program can be used with the [tagbar] Vim plugin: https://github.com/wsdjeg/mdctags.rs#config-mdctags-for-tagbar
I'm using it and it's working fine so far.

[tagbar]: https://github.com/preservim/tagbar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107738
base-commit: 74854fa3b9a5c4dbb70789bedadfa4fee6f0b117
