From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Sun, 14 Mar 2021 20:34:25 +0000
Message-ID: <116348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116348
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done by specifying pkg-config in the makeFlags, ensuring that the correct pkg-config is injected.

Depends on changes that are currently only in staging:

- 07ecf87693fec1032c19ba1f5b41dc9cf260abb2
- 4f6ec19dbc322d7ce8df9108b76e0db79682353e

See https://github.com/NixOS/nixpkgs/pull/114902 for those changes.

Note that in order to properly cross-compile this, you'll need to cherry-pick those two commits (since otherwise systemdMinimal doesn't compile, which is somewhere in the dependency chain). Since they're in staging, I expect them to come to master sometime soon. And if they don't, this is still valid.

This pull request supersedes https://github.com/NixOS/nixpkgs/pull/91422 and fixes #91418.

###### Motivation for this change

Improve cross-compilation support. This is somewhere in the dependency chain for phoc (which is not yet in nixpkgs, but I pulled it in my repo), so I want this to build. The previous PR was stale, so I picked this up and this seems to be all that needs to be done.

Please let me know if this is the correct way to do this, I'm not sure (and I see different patterns in nixpkgs, so not really sure...). It does build though, so there's that.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    - [x] Tested using `dnscrypt-proxy2.nix` (Which proves that the native dnsmasq at least starts)
    - [x] Tested using `kubernetes/dns.nix` (Which seems to hit dnsmasq somewhat more than just checking if it starts)
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`) -> They at least print help info, not tested further.
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116348
base-commit: cc6e2d60db1987a5b896ef089c3f67b20d9861a9
