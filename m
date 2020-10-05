From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Mon, 05 Oct 2020 01:06:28 +0000
Message-ID: <99604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

[Cagebreak](https://github.com/project-repo/cagebreak) is a Wayland tiling compositor inspired by ratpoison and based on wlroots.

In order to test the binary, the user **MUST** create the file `$XDG_CONFIG_HOME/cagebreak/config` otherwise the program segfaults.
The upstream example configuration is made available in `"${cagebreak.contrib}/share/cagebreak/config"`.
``` console
$ nix path-info -Sh '.#cagebreak'
/nix/store/zb3hh4pklhd6h5symq3nfp7hzg178bc4-cagebreak-1.4.2	 205.6M
```
I am neither a ratpoison user nor a cagebreak user (yet).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99604
base-commit: a5b39226977b9ad799b78785da20543e34dbd14d
