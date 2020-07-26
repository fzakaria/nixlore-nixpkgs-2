From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] oci-tools: Adds additional arguments and fixes a bug
Date: Sun, 26 Jul 2020 14:52:57 +0000
Message-ID: <93923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93923
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

This improves the `pkgs.ociTools.buildContainer` with some additional arguments. It also formats the file and fixes a bug where one of the arguments was unused.

Assuming the new arguments are left with default values, the derivation is almost identical to what it was before this commit. The only different is that the key `process.env` in `config.json` was not present before, while after this commit it will be an empty dictionary.

I am currently using this improved `ociTools` on my machine to build an ephemeral tor-browser inside a container, which is then started with `runc`.

The added arguments are:

* `uid` => put into `process.user.uid` in `config.json`
* `gid` => put into `process.user.gid` in `config.json`
* `processEnv` => mapped to the right format and put into `process.env` in `config.json`.
* `namespaces` => mapped to the right format and put into `linux.namespaces` in `config.json`.
* `shm-size` => put into the mount options for the `/dev/shm` mount entry in `config.json`.
* `extraConfig` => merged with the existing attributes in `config.json`.
* `extraSetupCommands` => run as part of the command to build the derivation. Useful for e.g. creating extra directories in the resulting rootfs.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93923
base-commit: ff5bdca1edb392c5e0159ed9d77cc4673fa37225
