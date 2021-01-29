From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autogen build possibly broken
Date: Fri, 29 Jan 2021 22:53:36 +0000
Message-ID: <111221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111221
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building configuration fails with

>RPATH of binary /nix/store/w01la776lpvg0r16bcbwi7l343y4ss0g-autogen-5.18.16-bin/bin/autogen contains a forbidden reference to /tmp/nix-build-autogen-5.18.16.drv-0/
builder for '/nix/store/dryipwqnp3igvk9qb3wnk3y77blg9fpy-autogen-5.18.16.drv' failed with exit code

**To Reproduce**
Steps to reproduce the behavior:
1. use a home.nix expression with home-manager (release-20.09) tracking release-20.09 (done here via commit sha256 NIX_PATH)
2. Set nix.useSandbox = false; in config.nix
3. Use non-Nixos, i. e. WSL+Archlinux

**Expected behavior**
home-manager 20.09 should according to home.nix update my configuration based on branch release-20.09 here.

**Additional context**

I have an additional home-sources.nix expression that just fetches the given branches home-manager.

with home-manager `release-20.09` and (["green"](https://hydra.nixos.org/build/135805452#tabs-buildinputs) commit on [release-20.09](https://github.com/NixOS/nixpkgs/tree/release-20.09))

I am running this:
```
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/85abeab48b5feda4b163e5bb32f50aad1164e415.tar.gz nix-shell --show-trace -E 'with import <nixpkgs> {}; mkShell { buildInputs = [ (callPackage ~/.config/nixpkgs/home-sources.nix {}).home-manager ]; }' --run "home-manager -b backup -f ~/.config/nixpkgs/home.nix switch"
```
Failing:

>RPATH of binary /nix/store/w01la776lpvg0r16bcbwi7l343y4ss0g-autogen-5.18.16-bin/bin/autogen contains a forbidden reference to /tmp/nix-build-autogen-5.18.16.drv-0/
builder for '/nix/store/dryipwqnp3igvk9qb3wnk3y77blg9fpy-autogen-5.18.16.drv' failed with exit code

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-19041-Microsoft, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels(dkahlenberg): `"nixpkgs-21.03pre266581.e5ce05cc1ee"`
 - nixpkgs: `/nix/store/jdaqpcp3zy963dqb22land7s2mwd4d2q-85abeab48b5feda4b163e5bb32f50aad1164e415.tar.gz`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111221
