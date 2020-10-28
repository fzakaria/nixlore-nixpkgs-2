From: "tarnacious" <tarnacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Updated Freecad fixes AddonManager bug
Date: Wed, 28 Oct 2020 10:30:40 +0000
Message-ID: <101915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101915
X-GitHub-Login: tarnacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the bug mentioned in the FreeCad commit below that prevents the AddonManager working in the packaged version in 20.03 and in the packaged version on master.

https://github.com/FreeCAD/FreeCAD/commit/72eb41b24f12b572d55081042160954b93f4614c

This PR updates the FreeCad package to the commit which was the most recently committed on FreeCad master when I built the  latest version, it includes the fix.

https://github.com/FreeCAD/FreeCAD/commit/0f875168b67536fd859ed44e1fe50d9b0a11f223

The hash I got running:

nix-prefetch-url --type sha256 https://github.com/FreeCad/FreeCad/archive/0f875168b67536fd859ed44e1fe50d9b0a11f223.tar.gz

Didn't work, so I just used the hast the build expected.

Not concerned if this PR doesn't get merged more an FYI that the current version seems to have an issue with the AddonManager.

Cheers

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [yes] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101915
base-commit: a151124ca3fe5f2577407e5ec1a9fbed0eb785ec
