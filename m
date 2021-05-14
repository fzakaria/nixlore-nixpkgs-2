From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blobfuse: 1.0.2 -> 1.3.7, separately build cpplite
Date: Fri, 14 May 2021 10:52:34 +0000
Message-ID: <122976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122976
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* Build was broken due to missing `<stdexcept>` include, fix available in newer upstream release
* Bumped version from 1.0.2 -> 1.3.7
* Build scripts have changed, `cpplite` (azure-storage-lite) is now built in a separate CMake run
* Upstream uses `build.sh` to manually copy resulting static libraries from `cpplite` build for `blobfuse` build, I put `cpplite` in a separate derivation and have the main `blobfuse` derivation depend on it
* Upstream build would not install `libazure-storage-adls.a` during `cpplite` build, instead relying on manual copying in `build.sh` script
* Added a patch to install `libazure-storage-adls.a` during `cpplite` build, so it is properly picked up during `blobfuse` build

The resulting binary works, but since I am not an Azure user, I could not test for actual functionality.

ZHF: #122042

@jonringer

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122976
base-commit: de8dbb21fbf740927ad2888bac59215a92a64ee0
