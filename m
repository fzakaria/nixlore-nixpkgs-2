From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nodePackages: add @swc in separate directory
Date: Tue, 16 Feb 2021 11:06:59 +0000
Message-ID: <113294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113294
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a proof of concept for splitting node packages into separate directories.
The idea is to keep groups of packages that belong together in the same directory. An example would be all the @babel packages for example.
The advantages are
- enable separate updating of packages.
    - If an update fails it's easily isolated
    - The contribution process is much easier. Right now trying to add one package takes north of 1h on my machine to run the script. You really have to want to add a new package to go through this. With this process, adding or updating would be 5 min max.
Disadvantages
- We have to figure out how to make a script to update all of them in their separate PR. Not sure how to do this yet

Please keep in mind.
- I'm not suggesting that we actually use exactly the scripts i used. Many different ways to do this are possible.

Ideas to take this forward
- How can we still have a script to update each separate dependency in their own PR.
- Perhaps we could add a maintainers attribute per package now
- I'm not sure I'm doing this the right way with

Please test with
`nix-build -A nodePackages.@swc/cli`

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113294
base-commit: 99eeda9fdbd36022694f413f9d79fd626b95e849
