From: "ozanvos" <ozanvos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools: fix build on Darwin
Date: Thu, 04 Mar 2021 14:00:40 +0000
Message-ID: <115083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115083
X-GitHub-Login: ozanvos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/110665

###### Motivation for this change

Following [Building and running Docker images](https://nixos.org/guides/building-and-running-docker-images.html) tutorial on macOS 11.2.1 and current master results in an error:
```sh
nix-build ./hello-docker.nix
error: attribute 'moby' missing, at /Users/osener/vcs/nixpkgs/pkgs/build-support/docker/default.nix:123:14
```
I traced it to `optionalAttrs (stdenv.isLinux)` declarations introduced in https://github.com/NixOS/nixpkgs/pull/109420 ([here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker/default.nix#L63) and [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker/default.nix#L122)) that prevents `moby` from being built on macOS. Per @quetz's comment, exposing the moby sources allows me to build Docker images on macOS.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115083
base-commit: 1b1bdeac67f6b63a1a5527c4be3081ae7097f693
