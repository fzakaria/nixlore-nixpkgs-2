From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/mastodon: update service configuration
Date: Sat, 13 Feb 2021 19:32:10 +0000
Message-ID: <113031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113031
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Changes:
 - Added trusted proxy to correct view session ip.
 - Now mastodon uses unix connections by default.
 - optimize permissions - only a of mastodon group is allowed access.
 - fixed mastodon-init-db script
```
ев 14 20:55:22 tech mastodon-init-db-start[77967]: psql: FATAL:  database "mastodon" does not exist
фев 14 20:55:22 tech mastodon-init-db-start[77965]: /nix/store/rb6r505d9saxff81sjmnlh12sxsp8874-unit-script-mastodon-init-db-start/bin/mastodon-init-db-start: line 6: [: -eq: unary operator expected
фев 14 20:55:30 tech mastodon-init-db-start[77970]: Your database collation is susceptible to index corruption.
фев 14 20:55:30 tech mastodon-init-db-start[77970]:   (This warning does not indicate that index corruption has occured and can be ignored)
фев 14 20:55:30 tech mastodon-init-db-start[77970]:   (To learn more, visit: https://docs.joinmastodon.org/admin/troubleshooting/index-corruption/)
```
 - runnnig mastodon in sandboxing mode

cc @erictapen @happy-river
~@adisbladis~ (note from adisbladis: I'm not maintaining mastodon, please don't CC me on reviews for this package)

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113031
base-commit: c36bcb913047ca48c6c8d1a5fb65d91327544b33
