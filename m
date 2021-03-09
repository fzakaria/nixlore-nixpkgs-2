From: "jgarte" <jgarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mint-lang package fails to install
Date: Tue, 09 Mar 2021 03:03:36 +0000
Message-ID: <115473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115473
X-GitHub-Login: jgarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
[mint](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/development/compilers/mint/default.nix#L29) fails to install with the following error:

**Screenshots**
```sh
$ nix-env -iA u.mint
installing 'mint-0.9.0'
these derivations will be built:
  /nix/store/b7fy9x3gn5133kqhp1zhldmqwl69n0sq-mint-0.9.0.drv
building '/nix/store/b7fy9x3gn5133kqhp1zhldmqwl69n0sq-mint-0.9.0.drv'...
unpacking sources
unpacking source archive /nix/store/q6s0c0srva5h5jhn8pj1p8fjn8va05vk-source
source root is source
patching sources
configuring
building
Resolving dependencies
Could not find commit 3fcb71ee6852040077dd1a2c8c55c67f4a95ba4e for shard "tree_template" in the repository https://github.com/anykeyh/tree_template.git
builder for '/nix/store/b7fy9x3gn5133kqhp1zhldmqwl69n0sq-mint-0.9.0.drv' failed with exit code 1
error: build of '/nix/store/b7fy9x3gn5133kqhp1zhldmqwl69n0sq-mint-0.9.0.drv' failed
```

**Additional context**
```sh
$ nix-channel --list
small https://nixos.org/channels/nixos-unstable-small
u https://nixos.org/channels/nixpkgs-unstable
uu https://nixos.org/channels/nixos-unstable
```
**Notify maintainers**
@manveru 

**Metadata**

```sh
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.95, NixOS, 20.09.2996.002c001ab6f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(jgart): `"small-21.03pre268368.a007152316a, u-21.03pre268255.e5b478271ea, uu-21.03pre268206.536fe36e23a"`
 - channels(root): `"nixos-20.09.2996.002c001ab6f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115473
