From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Activation script for binfmt fails
Date: Wed, 17 Jun 2020 18:03:49 +0000
Message-ID: <90683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90683
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With `boot.binfmt.emulatedSystems = [ "armv7l-linux" ];` set on an aarch64 machine, switching to a new config with nixos-rebuild produces the following error:
```
ln: invalid option -- 'c'
Try 'ln --help' for more information.
Activation script snippet 'binfmt' failed (1)
```
The relevant snippet in `/nix/var/nix/profiles/system/activate` is as follows:
```
#### Activation script snippet binfmt:
_localstatus=0
mkdir -p -m 0755 /run/binfmt
ln -sf /nix/store/d805030x8w6qzn3nrjfqd37pgl4rrcwr-bash-4.4-p23/bin/bash -c '"$@"' -- /run/binfmt/armv7l-linux


if (( _localstatus > 0 )); then
  printf "Activation script snippet '%s' failed (%s)\n" "binfmt" "$_localstatus"
fi
```
It looks like it expected a file path, but the `interpreter` it got was `/nix/store/d805030x8w6qzn3nrjfqd37pgl4rrcwr-bash-4.4-p23/bin/bash -c '"$@"' --` instead.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `boot.binfmt.emulatedSystems = [ "armv7l-linux" ];` in `/etc/nixos/configuration`
2. Run `nixos-rebuild switch`

**Expected behavior**
It switches to the new system without any errors, and creates `/run/binfmt/armv7l-linux`as a symlink to something.

**Notify maintainers**
@shlevy @matthewbauer

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"aarch64-linux"`
 - host os: `Linux 5.7.0, NixOS, 20.09.git.c9abca93271 (Nightingale)`
\<nix-info appeared to hang after the first two lines\>

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: boot.binfmt
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90683
