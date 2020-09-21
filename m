From: "mpolden" <mpolden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] restic: 0.9.6 -> 0.10.0 (incomplete)
Date: Mon, 21 Sep 2020 19:45:07 +0000
Message-ID: <98419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98419
X-GitHub-Login: mpolden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New version: https://github.com/restic/restic/releases/tag/v0.10.0

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Note:

This is currently incomplete. The package builds, but restic's tests fail because `fusermount` is unavailable. I'm not sure how this should be solved. Example:
```
integration_fuse_test.go:63: unexpected error: fusermount: exec: "fusermount": executable file not found in $PATH
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98419
base-commit: 4eb55225a17b2b3cccc0f5c4a4adf7e83500f444
