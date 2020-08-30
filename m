From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cut-the-crap: Depend on c2hs
Date: Sun, 30 Aug 2020 15:08:44 +0000
Message-ID: <96681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96681
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
This makes the 1.4.x builds less broken: It evaluates and starts building now at least.
The header file is still missing, which is fixed in the 1.4.1 release.

To debug further I need the hackage be regenerated.

The root cause of this breakage is the added dependency of pocketsphinx.
cabal2nix seems to be able to figure that part out,
but not something like c2hs (arguably this is a bug in cabal2nix),
I suppose few people link directly to C.
I just didn't know header
files wouldn't be included in the sdist. (I thought specifying an
include dir was enough).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
       I can't quite test untill hackage gets regenerated. I just want to make it build at least.
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96681
base-commit: 4eb6f6b18f6811fb7de9c795d86c1ca01f3ada8f
