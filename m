From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] fix some dead meta.homepage entries
Date: Fri, 13 Nov 2020 10:41:19 +0000
Message-ID: <103682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103682
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
i spotted `pkgs.elvis.meta.homepage` was broken on https://repology.org/repository/nix_unstable/problems
i fixed that and had a quick look through other domain issues on that page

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


###### Notes
`pg_top` gets its source from the same domain as its homepage, and that domain seems to have been recycled by now, it does not have a listed maintainer
i feel like updating its `meta.homepage` would oblige me to also fix the source and complicate this PR, so i leave that to a future interested party...
`openlibm` could (should?) be changed to use `fetchFromGitHub` and the newer repo owner name.

tag @ttuegel, @orivej and @cillianderoiste as they're listed as maintainers for some of the affected packages

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103682
base-commit: cf30b008c992c87387599951888a879e94187633
