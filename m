From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gem-config: make nokogiri use pkg-config
Date: Tue, 12 Jan 2021 03:47:29 +0000
Message-ID: <109076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109076
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`nokogiri` 1.11.x is broken with current nixpkgs. This can be reproduced with:
```
nix-build --option sandbox true --expr '(import ./. {}).rubyPackages_2_7.nokogiri.override { version = "1.11.1"; source.sha256 = "1ajwkqr28hwqbyl1l3czx4a34c88acxywyqp8cjyy0zgsd6sbhj2"; }'
```
The error is that `zlib` can't be found.

###### Things done

This can be fixed by specifying the `lib` and `include` directories separately but I also took the opportunity to just make it use `pkg-config` instead. I'm not sure what the original reasons for not using it were, possibly it just didn't use `pkg-config` at the time. I've tested the build with the current version of nokogiri in nixpkgs and it builds fine as well.

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109076
base-commit: 1e678a98d56003bb73e7fb22bcae7eeff0bc699e
