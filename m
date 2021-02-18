From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvme-cli: add libuuid input
Date: Thu, 18 Feb 2021 23:48:41 +0000
Message-ID: <113660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113660
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `nvme-cli` tool has a `gen-hostnqn` option which is not currently supported in Nix. In order to better support users of NVMe devices, this feature would be helpful to enable.

Current status:
```bash
$ nix shell -f '<nixpkgs>' nvme-cli -c "nvme" gen-hostnqn
"gen-hostnqn" not supported. Install lib uuid and rebuild.
```
After this PR:
```bash
$ nix shell -f . nvme-cli -c "nvme" gen-hostnqn
nqn.2014-08.org.nvmexpress:uuid:dd4888a6-2e02-40ac-87fe-2c4470509999
```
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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113660
base-commit: 8df4ea8d28ac57f028281a165a24d72f7206f4c5
