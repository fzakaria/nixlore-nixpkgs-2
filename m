From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Sun, 09 May 2021 01:42:52 +0000
Message-ID: <122287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Release Notes](https://github.com/tootsuite/mastodon/releases/tag/v3.4.0)

Regarding the Upgrade Process the following should work:

1. Deploy the upgrade
2. Clear the cache by running `mastodon-env tootctl cache clear` as user `mastodon`.
3. Restart all Mastodon services.

Everything else, like database migration or asset precompilation is done by the Mastodon module.

###### Things done

- Ran the `update.sh` script
- Use Ruby 3.0
- Remove pinning of NodeJS, so that we use NodeJS 14 now.
- Replaced some occurences of `rake` with `rails`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/122287
base-commit: 489cfcf8c527e237d874ce64e12c388136fb32aa
