From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exaile: init at 4.1.1
Date: Mon, 26 Apr 2021 17:03:05 +0000
Message-ID: <120761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimers:

- I haven't tested the binary built on master because I run the stable channel on my workstation and it fails with the error `ImportError: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version GLIBC_2.32' not found (required by /nix/store/ap4d6cqfhakl2dp6081z2c6bsdcinsha-glib-2.66.8/lib/libglib-2.0.so.0)`. However the binary works fine when I backport this branch to 20.09 so I believe this is just a case of glibc incompatibility.
- I tested that enabling the optional dependencies allows the plugins to load but I did not test the functionality of all of them. Also there are a plugin or two with dependencies that aren't in nixpkgs yet so those still wont work.
- I do find it a bit weird that a package like this would have so many optional inputs but that is my deferral to upstream's decision to implement all these features as plugins with [optional dependencies](https://exaile.readthedocs.io/en/stable/user/deps.html#optional-dependencies). Let me know if there's a better way to handle this or if you disagree with my choices of default settings.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120761
base-commit: 6fedf3160d2c77da884f30ad318f97b07b4973f2
