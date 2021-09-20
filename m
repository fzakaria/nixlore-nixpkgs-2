From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (vimPlugins.vim-plug, potentially others) buildVimPluginFrom2Nix installs files to root
Date: Mon, 20 Sep 2021 13:14:55 +0000
Message-ID: <138644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138644
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On unstable, nixpkgs.vimPlugins.vim-plug installs all its files to the root. On 21.05, it installs them properly into `share/

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add both the 21.05 and unstable channels with nix-channel
2. Run `nix-channel --update`
3. `nix-env -f '<unstable>' -iA vimPlugins.vim-plug`
4. Run `ls .nix-profile`:
```
$ ls .nix-profile
bin  doc  etc  lib  LICENSE  manifest.nix  plug.png  plug.vim  README.md  share  test
```
### Expected behavior

5. `nix-env -f '<21.05>' -iA vimPlugins.vim-plug`
6. Run `ls .nix-profile` and record the result
```
$ ls .nix-profile
bin  etc  lib  manifest.nix  share
```
### Additional context

`buildVimPluginFrom2Nix` being the problem is an assumption from my side, as I looked into the code and no manual build steps seem to take place when vim-plug is being built.

I didn't test it, but this would mean that pretty much all vim plugins are affected.

### Notify maintainers
@teto
@timokau
@siraben

I added you since you touched most of the codebase here, but maybe someone else needs to know about this, too?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.19-1-MANJARO, Manjaro Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixpkgs-21.05.3248.6120ac5cd20"`
 - channels(felix): `"21.05-21.05.3248.6120ac5cd20, unstable-21.11pre316684.79c444b5bde, nixos-21.05-21.05.3248.6120ac5cd20"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138644
