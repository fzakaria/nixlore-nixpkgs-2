From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nzbhydra2: use openjdk11
Date: Tue, 04 May 2021 14:14:08 +0000
Message-ID: <121697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121697
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Use `openjdk11` for `nzbhydra2` ("You need Java (at least 8, at most 15)." https://github.com/theotherp/nzbhydra2/#how-to-run / https://github.com/theotherp/nzbhydra2/issues/697).

With the default jre (version 16) nzbhydra2 does not start (`nixos/tests/nzbhydra2.nix` also fails).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/wp7ywmvmrfznqqwfyrh61rjh6qp9qjmz-nzbhydra2-3.13.2	 1528118504 (before)
/nix/store/bc9605igp1x9a50g7iw3k0ikf0bxs1kn-nzbhydra2-3.13.2	 1339522568
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121697
base-commit: 745a8ea5034da9c45ef289c608112868b934317d
