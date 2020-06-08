From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Generated factorio mods
Date: Mon, 08 Jun 2020 12:06:34 +0000
Message-ID: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Simplify factorio mod management in NixOS.

Todos:
- [x] Handle incompatible dependencies (prefixed by "!").
- [ ] Handle missing optional dependencies, i.e. optional dependencies that are not in factorio-mods.
- [ ] Handle mods for stable (0.17) and experimental (0.18) factorio. Provide factorio-mods and factorio-mods-experimental, similar to factorio and factorio-experimental.
- [ ] Handle/mention the licenses of the mods.
- [ ] Squash (some) commits and submit PR.

Future improvements (not in this PR):
- Include some more mods. In addition to Bob's mods I'd like to have Angel's mods, the AAI mods and RSO since I currently use them and they have a pretty high rating.
- Get in touch with the factorio devs and ask them for sha256 checksums for the mods, so we can get rid of sha1.

Additional informaiton:
- I use sha1 for veriying the downloaded mods. This is nice, because we get the sha1 sum from the mod portal api and I don't need to download all mods for each update but it is also not nice, because it's sha1.
- I currently ignore hidden optional deps (prefixed with "(?)"). I'm not sure if it would make sense to handle them any other way than ignoring them.
- Some mods are available on github (e.g. Angel's mods). Does it make sense to build them from source instead of using this "general solution"? => I go for the uniform solution and take all mods from the mod portal.
- Recommended dependencies might make sense but AFAIK they are only a concept in texts (e.g. Bob's mods should be used together) and not available from the API. Should we remove them or manually add them to the json (and keep them when updating)? => I ignore them for now.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89799
base-commit: 511f062729e7f214cbc29b5bf88e7b199ffd0cda
