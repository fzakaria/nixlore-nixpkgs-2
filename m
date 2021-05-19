From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: configuration-common.nix -> overrides.nix
Date: Wed, 19 May 2021 08:26:43 +0000
Message-ID: <123647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123647
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up of https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-843640502

configuration-common.nix is unclear, prefer to use a similar scheme as
pkgs/misc/vim-plugins/overrides.nix and pkgs/development/lua-modules/overrides.nix ?
for consistency.

I think we could remove initial-packages.nix that is just a redirection towards haskell-packages.nix (why is it there in the first place ?).

I would also like some opinions on renaming hackage-packages.nix . The filename is informational but vimPlugins and lua use `generated` as part of the filename which I like too (it's easy to skip the header at the top of hackages-packages.nix saying it's generated) but:
-  `hackage-generated.nix` could contain just the revision/date of hackage we used
-  `generated-packages.nix` loses the notion of hackage but do we care ?
-  `hackage-generated-packages.nix` is long but it contains everything

###### Motivation for this change
harmonize filenames across language ecosystems

cc @cdepillabout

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123647
base-commit: ea87fc7c63bd906871c7182a9c385e879fbb8311
