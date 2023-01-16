From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vagrant fails to build on NixOS x86_64
Date: Mon, 16 Jan 2023 22:09:57 +0000
Message-ID: <211153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211153
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *vagrant*

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/6vgym9mwsq0dy9l370rqwjn9a4xv6xpk-v2.2.19.tar.gz
source root is vagrant-2.2.19
setting SOURCE_DATE_EPOCH to timestamp 1636146944 of file vagrant-2.2.19/website/vercel.json
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/fwad3q8absnzn5f69vdlm6qxsqjnxsa1-unofficial-installation-nowarn.patch
patching file bin/vagrant
Hunk #1 succeeded at 204 (offset 49 lines).
applying patch /nix/store/8j72vpds1r418jisgcv0gbgn1q2acm6x-use-system-bundler-version.patch
patching file lib/vagrant/bundler.rb
Hunk #1 succeeded at 484 (offset 14 lines).
applying patch /nix/store/l8daz6dfgaw0yirvj5hk46fh3104f7d3-0004-Support-system-installed-plugins.patch
patching file lib/vagrant/plugin/manager.rb
patching file lib/vagrant/plugin/state_file.rb
applying patch /nix/store/92hnx2irdvxwjilfh6z3lch1plzi75vg-0001-Revert-Merge-pull-request-12225-from-chrisroberts-re.patch
patching file bin/vagrant
patching file lib/vagrant.rb
patching file lib/vagrant/bundler.rb
patching file lib/vagrant/errors.rb
Hunk #1 succeeded at 644 (offset 8 lines).
patching file lib/vagrant/plugin/manager.rb
patching file templates/locales/en.yml
Hunk #2 succeeded at 1251 (offset 13 lines).
Hunk #3 succeeded at 3026 (offset 28 lines).
patching file test/unit/bin/vagrant_test.rb
patching file test/unit/vagrant/bundler_test.rb
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
@nix { "action": "setPhase", "phase": "installPhase" }
installing
buildFlags: 
failure: $gempkg path unspecified

```
### Additional context

Error encountered when upgrading to the latest nixos-unstable-small c85d08692966cf022b0a741a794cb1650602d8af.

It looks like it broke with the last staging-next merge, but I have no idea which of the changes is relevant. https://github.com/NixOS/nixpkgs/pull/209180

### Notify maintainers

@Ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.17, NixOS, 23.05 (Stoat), 23.05.git.befc83905c96`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-21.11pre329341.9e70e9f732f"`
 - nixpkgs: `/etc/nixos/aij/unstable`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211153
