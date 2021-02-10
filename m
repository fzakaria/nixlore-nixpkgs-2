From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nmigen: update to current git HEAD
Date: Wed, 10 Feb 2021 05:07:04 +0000
Message-ID: <112614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112614
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The nmigen ecosystem is quite old in Nix. This PR updates the packages to the current git HEAD. While I was in there, I also fixed Symbiyosys, which had a broken interpreter line that caused some nmigen unit tests to be disabled.

I'm presenting these 4 commits as a single PR because 3 of them are trivial "update this python package" changes, and the 4th is a reasonably trivial bugfix to enable the other 3 commits.

Tested:

```
nix-build -A python38Packages.nmigen -A python38Packages.nmigen-boards -A python38Packages.nmigen-soc -A symbiyosys
```

Ran the `sby` binary to confirm that it now works (but also, the re-enabled nmigen tests now pass).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112614
base-commit: 638a41a82559dc6e52860fdedcc1e8713db56dd2
