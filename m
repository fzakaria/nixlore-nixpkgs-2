From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-gitignore does not ignore .git
Date: Sat, 08 Aug 2020 19:25:11 +0000
Message-ID: <94959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94959
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nix-gitignore lets the hash of the source change when some file changes in .git (notably .git/FETCH_HEAD)

**To Reproduce**
Steps to reproduce the behavior:
1. create a git repo in `./foo`
2. create a default.nix as follows:
```nix
let pkgs = import <nixpkgs> {}; in
pkgs.nix-gitignore.gitignoreSource [] ./foo
```
3.
```console
$  nix-instantiate --eval  
"/nix/store/pn2sd3g1p40s6xr4n3xfsq01nlhf9sdc-foo"                                                                                                                                                  
$  touch foo/.git/bar                                                                                                                                                              
$  nix-instantiate --eval 
"/nix/store/rsbckb74cfr5n07y574k7vjhkid13g6n-foo"
```
**Expected behavior**
Hash does not change

**Additional context**
I intend to open a PR to fix this soon

**Notify maintainers**
@siers

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.11, NixOS, 20.03.2685.977000f149b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2685.977000f149b, nixos-hardware, nixos-unstable-20.09pre236721.840c782d507"`
 - channels(symphorien): `"home-manager-20.03"`
 - channels(foo): `"home-manager-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nix-gitignore
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94959
