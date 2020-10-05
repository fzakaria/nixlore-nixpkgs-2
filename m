From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update-python-libraries: add github fetcher
Date: Mon, 05 Oct 2020 17:15:20 +0000
Message-ID: <99635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99635
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation for this change
was tired of it only supporting pypi

I use the `nix eval -f <NIXPKGS_ROOT>/default.nix python3Packages.<package>.src.meta.homepage` to determine the owner and repo. NIXPKGS_ROOT is determined from script location, not an environment variable though.

Some limitations:
  - If the attr  name and directory name differ, it will fail the update
  - can't handle "unstable" checkouts due to version logic not being able to handle it ('2018-08-22' vs '1.2.1')?
  - If a package is disabled for python3, it will also fail due to the evaluation will throw the "<pname> is not supported for python3.8"
    - Maybe this is a plus? a previously python2-only library will probably need some manual work to get working.
  - If `GITHUB_API_TOKEN` (taken from vim plugin conventions) is not given, then user will be limited to 100 api requests; instead of 5000

If an update does fail, the entire update job will still succeed, similar to existing behavior.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99635
base-commit: 6bfc199531d12b716dd328765599930f5809dccb
