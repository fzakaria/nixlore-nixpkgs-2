From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [20.03] curl: 7.68.0 -> 7.70.0; apply patches for CVE-2020-8169 and CVE-2020-8177
Date: Wed, 24 Jun 2020 13:54:42 +0000
Message-ID: <91408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91408
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Two security advisories were published today:
- https://www.openwall.com/lists/oss-security/2020/06/24/1
- https://www.openwall.com/lists/oss-security/2020/06/24/2

Master fixes them in #91399
@NinjaTrappeur tried applying the patches to 7.68.0, which did not work.

So I cherry-picked the bumps up to 7.70.0, a known good version that was used on master, and applied the patches there.

This additionally unblocks #86999, where a WolfSSL security bump was stuck because it required an API change to cURL.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/91408
base-commit: acaa67312348a00013c3863947f0fd3686a48907
