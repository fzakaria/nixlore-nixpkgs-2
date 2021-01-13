From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ceph: 15.2.7 -> 15.2.8
Date: Wed, 13 Jan 2021 15:14:26 +0000
Message-ID: <109286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109286
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Although we probably aren't affected by: CVE-2020-27781, we might as well just get nixpkgs bumped to latest minor release.
this PR closes #109151 (if also backported to 20.09)

Regarding the boost bump: ceph v15.2.8 no longer builds with boost v1.6X, because of this change: https://github.com/ceph/ceph/commit/5d5f9a0d41721f08b19f8425149fd13f4ef13696 and it doesn't build with latest boost (1.75) either. The choice of v1.72 is based on the ceph cmake-files selecting that version, although I also tested it working fine with 1.73.
(https://github.com/ceph/ceph/blob/v15.2.8/cmake/modules/BuildBoost.cmake#L151)

The single-node and multi-node tests passed locally on my machine.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109286
base-commit: 9e2880e5fa0cda607ad670cde12dc93735d2f97a
