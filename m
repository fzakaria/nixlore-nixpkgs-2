From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [20.09] hedgedoc: 1.6.0 -> 1.7.1 (security)
Date: Mon, 28 Dec 2020 12:15:41 +0000
Message-ID: <107790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107790
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

The update of `hedgedoc` (formerly known as `codimd`) should be backported to `release-20.09` for the following reasons:

* Upstream only supports the latest version (https://github.com/hedgedoc/hedgedoc/blob/master/SECURITY.md#supported-versions)
* CVE-2020-26286, CVE-2020-26287 need to be fixed

This includes changes from #107762, #105385. The change is backwards-compatible since the original data-path (`/var/lib/codimd`) is still used if `stateVersion < 21.03`.

cc
* @WilliButz (author of the update)
* @NixOS/backports
* @petabyteboy who also worked on a codimd update quite recently and might be interested in this.

__Note:__ 16b61e7 is additionally needed. @WilliButz and I are currently not sure why this is needed for the backport, but everything works fine on `master`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107790
base-commit: 5c4638931ea01e0edb62cbd400c218562a29a26b
