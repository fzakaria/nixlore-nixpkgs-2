From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] miniflux: remove adminCredentialsFile option
Date: Sat, 19 Dec 2020 00:19:38 +0000
Message-ID: <107180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107180
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

[about 6 months ago](https://github.com/miniflux/v2/commit/d2f4ed93df5e1866c5389aa2a687a6bc3c944b1d), upstream [added](https://miniflux.app/docs/configuration.html) the ability to load these variables from a file directly, via `ADMIN_USERNAME_FILE` and `ADMIN_PASSWORD_FILE`. This feature is included in the version in nixpkgs, `2.0.23`.

Therefore, we don't need the adminCredentialsFile option as it's now redundant. It seems like behavior isn't well defined if both the direct and as-file variables are set, so I've added some janky logic to not set a default if the other is set (though I've tested all 3 possible input states and it seems to work as expected).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107180
base-commit: 1db8a438773d81fce7f6fee323669eda91edc821
