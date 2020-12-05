From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] matomo: 3.14.1 -> 4.0.4
Date: Sat, 05 Dec 2020 14:42:46 +0000
Message-ID: <105983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105983
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i might have a problem with compulsive formatting (especially w.r.t. lists)

[there should probably be a note somewhere about a manual database upgrade step that should be done (this is the note)](https://matomo.org/faq/how-to-update/how-to-convert-the-database-to-utf8mb4-charset/)

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

various versions of 4.0.x (beta versions too. currently this PR, 4.0.4) have been running on my server for a few weeks now. I tested upgrades and new installs (on... 4.0.1 i think) in a vm.

there may be a change to how it handles reverse proxies I'm not sure. also not sure if a module change is in order or not. (it doesn't like letting me log into matomo.$domain but stats.$domain is fine. it might not have liked matomo.$domain before either, I don't remember. too late for me to check now :smile: )

@florianjacob @aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105983
base-commit: a6e78f015cda426447ee0771377c4a810d366988
