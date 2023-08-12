From: "MaxDaten" <MaxDaten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dockerTools.mergeImages` fails during `cp -R --no-clobber inputs/*/* image/`
Date: Sat, 12 Aug 2023 01:44:55 +0000
Message-ID: <248616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248616
X-GitHub-Login: MaxDaten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Relevant snippet
```nix
allImages = pkgs.dockerTools.mergeImages [pkgs.dockerTools.examples.bash pkgs.dockerTools.examples.editors];
```
while building it fails with
```console
merge-docker-images> cp: not replacing 'image/manifest.json'
merge-docker-images> cp: not replacing 'image/repositories'
```
I copied over the `mergeImages` for debugging, this is the full output:
```console
merge-docker-images> ++ cp --version
merge-docker-images> cp (GNU coreutils) 9.3
merge-docker-images> Packaged by https://nixos.org
merge-docker-images> Copyright (C) 2023 Free Software Foundation, Inc.
merge-docker-images> License GPLv3+: GNU GPL version 3 or later <https://gnu.org/licenses/gpl.html>.
merge-docker-images> This is free software: you are free to change and redistribute it.
merge-docker-images> There is NO WARRANTY, to the extent permitted by law.
merge-docker-images> Written by Torbjorn Granlund, David MacKenzie, and Jim Meyering.
merge-docker-images> ++ cp -R --no-clobber inputs/akjqhxwizhq4lsayp6d84jhizhb0d2f5-docker-image-editors.tar.gz/384aa297696e62821c05f5f17971159261bdfee72165798dded1c5a60c560b6e.json inputs/akjqhxwizhq4lsayp6d84jhizhb0d2f5-docker-image-editors.tar.gz/b6ec94e71300b779d937b6f5cacf60812de422f93a9f39e1a26367a5d415d0d9 inputs/akjqhxwizhq4lsayp6d84jhizhb0d2f5-docker-image-editors.tar.gz/manifest.json inputs/akjqhxwizhq4lsayp6d84jhizhb0d2f5-docker-image-editors.tar.gz/repositories inputs/jqph7v8indv6gxbzxg9kgr2zwks7chf2-docker-image-bash.tar.gz/62558baac1ad9937e169eaf1749967ff0eef434c6e8f5e93100b6ead11d1ab70.json inputs/jqph7v8indv6gxbzxg9kgr2zwks7chf2-docker-image-bash.tar.gz/cd0ccc67279db10259d3aaceded3d8b77774f52bf3efa06f2a2cb958608ef8ce inputs/jqph7v8indv6gxbzxg9kgr2zwks7chf2-docker-image-bash.tar.gz/manifest.json inputs/jqph7v8indv6gxbzxg9kgr2zwks7chf2-docker-image-bash.tar.gz/repositories image/
merge-docker-images> cp: not replacing 'image/manifest.json'
merge-docker-images> cp: not replacing 'image/repositories'
```### Steps To Reproduce
Steps to reproduce the behavior:
1. Add snippet as flake default output
2. `nix build .#packages.aarch64-linux.default -L -v`

> I can provide a minimal example flake tomorrow, if necessary

### Expected behavior

Build should succeed and images should be loadable via `docker load < result`

### Additional context

Patching the `cp` as follows:
```bash
cp -R --no-clobber inputs/*/* image/ || true
```fixes the problem, but would probably hide other cp errors.

Maybe the behavior of coreutils/cp changed in the recent versions. At least the current manual states it will fail silently.
https://www.gnu.org/software/coreutils/manual/coreutils.html#index-_002dn-11

### Notify maintainers

@roberth @utdemir @considerate

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(jloos): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
I'm using a linux-builder on my machine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248616
