From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] nixos/github-runner: init at v2.277.1
Date: Thu, 18 Mar 2021 20:01:18 +0000
Message-ID: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#101426

Adds [GitHub Actions Runner](https://github.com/actions/runner) to nixpkgs. Only `x86_64-linux` is supported right now. The .NET tests are run in the check phase and pass (apart from some online tests).

Required quite a few source patches to make it work with Nix:
- Tries to obtain the hash of the latest Git commit. Patched out and replaced by passing the `rev` from `fetchFromGitHub` to the property `GitInfoCommitHash` directly.
- Updates itself if a new release is detected. This cannot be disabled (see https://github.com/actions/runner/issues/485), hence, it's patched out.
- Assumes that its root is writable which is not the case for Nix as it resolves to the read-only Nix store. Introduced an environment variable `RUNNER_ROOT` which allows changing the root directory.
- Tries to install a systemd service when registering a new runner. Also patched out.
- The original release also includes Node. Replaced by a symlink to Nix's Node.

The output derivation tries to resemble the structure of the upstream releases where it makes sense. Also, the scripts `config.sh` and `run.sh` are fully usable.

Also adds a NixOS module:
- If any of the options `name`, `url`, `runnerGroup`, `extraLabels`, `tokenFile` or its content changes, a registration is triggered.
- Relies on systemd life cycle management and isolation where possible.

Thanks @Trundle for helping out 🙏🏻

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116775
base-commit: fa9cd72c09fe2e296481c7788bd4126e5eac6d84
