From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkDerivation.installPhase fails without a Makefile
Date: Sun, 01 Jan 2023 14:01:15 +0000
Message-ID: <208625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208625
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Without a `Makefile` the installPhase of `pkgs.stdenv.mkDerivation` simply fails. For projects that don't use `make`, they consistently have use `dontInstall = true;`

### Steps To Reproduce
```sh
rm -rf /tmp/my-derivation
mkdir -p /tmp/my-derivation/bin
cd /tmp/my-derivation
echo '
{ pkgs ?  (import <nixpkgs> {}), ...}:
pkgs.stdenv.mkDerivation {
  name = "my-derivation";
  src = ./.;
}
' > default.nix
echo '#!/usr/bin/env bash
echo Hello there' > bin/hello.sh
chmod +x bin/hello.sh
nix-build
```
**output**
```
this derivation will be built:
  /nix/store/mr57j1cg42sh0gbmzzbphm5bjbca42cc-my-derivation.drv
building '/nix/store/mr57j1cg42sh0gbmzzbphm5bjbca42cc-my-derivation.drv'...
unpacking sources
unpacking source archive /nix/store/yd34hij6qplaqn61ayx247754p32dnlk-my-derivation
source root is my-derivation
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
install flags: SHELL=/nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash install
make: *** No rule to make target 'install'.  Stop.
error: builder for '/nix/store/mr57j1cg42sh0gbmzzbphm5bjbca42cc-my-derivation.drv' failed with exit code 2;
       last 10 log lines:
       > unpacking source archive /nix/store/yd34hij6qplaqn61ayx247754p32dnlk-my-derivation
       > source root is my-derivation
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > no Makefile, doing nothing
       > installing
       > install flags: SHELL=/nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash install
       > make: *** No rule to make target 'install'.  Stop.
       For full logs, run 'nix log /nix/store/mr57j1cg42sh0gbmzzbphm5bjbca42cc-my-derivation.drv'.
```
### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Other phases like [the build phase don't fail](https://github.com/NixOS/nixpkgs/blob/5a9a3353342fc2a964c58f91ef8cbb19585c3af8/pkgs/stdenv/generic/setup.sh#L1095) without a Makefile however this phase always does. It would be great if it worked out of the box by e.g copying the sources to `$out`, which I would consider a sane default. That's because using `dontInstall = true;` in the sample code above just fails at the next phase because `$out` is simply empty:
```
this derivation will be built:
  /nix/store/mjiy6zkl2ikag2wkyyhniblamhfz3slw-my-derivation.drv
building '/nix/store/mjiy6zkl2ikag2wkyyhniblamhfz3slw-my-derivation.drv'...
unpacking sources
unpacking source archive /nix/store/9xd9a51d97pb8ya80gmyfzisysxli473-my-derivation
source root is my-derivation
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
post-installation fixup
find: '/nix/store/j45k0r86kjb48ydgy5s12r4j0zyscwqg-my-derivation': No such file or directory
strip is /nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/strip
error: builder for '/nix/store/mjiy6zkl2ikag2wkyyhniblamhfz3slw-my-derivation.drv' failed to produce output path for output 'out' at '/nix/store/mjiy6zkl2ikag2wkyyhniblamhfz3slw-my-derivation.drv.chroot/nix/store/j45k0r86kjb48ydgy5s12r4j0zyscwqg-my-derivation'
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.1137.dac57a4eccf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208625
