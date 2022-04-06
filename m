From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keybase,kbfs: Derivation fails on build- fails to produce service script
Date: Wed, 06 Apr 2022 19:43:52 +0000
Message-ID: <167570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167570
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building fails because keybase kbfs derivation cannot produce service script

### Steps To Reproduce
Steps to reproduce the behavior:
1. from a64987375ffc8e9cc093150596c9bee215e4d6f4
2. in home manager config
```
  services = {                                                                                                                                                                                                                    
    keybase.enable = inputs.sensitive.lib.keybase.enable;                                                                                                                                                                         
    kbfs = {                                                                                                                                                                                                                      
      enable = inputs.sensitive.lib.keybase.enable;                                                                                                                                                                               
      mountPoint = "keybase";                                                                                                                                                                                                     
    };                                                                                                                                                                                                                            
  };
```
(or see https://github.com/dmadisetti/.dots/blob/main/nix/home/dylan.nix#L64-L70)
3. sudo nixos-rebuild switch -j auto --flake ".#"


last working commit 73ad5f9e147c0d2a2061f1d4bd91e05078dc0b58 (but I can look for something more recent, i didn't see anything obvious that might have broken this since March 14th)

### Expected behavior
We shouldn't fail! I suppose this could be a home-manager bug- but it looks to me like kbfs is the offender since I can build when I turn this off.

### Screenshots
If applicable, add screenshots to help explain your problem.
![2022-04-06_15-12-17](https://user-images.githubusercontent.com/2689338/162052452-4e524ecc-1337-466f-91cd-9d813c7e5b71.png)


### Additional context
The same failure occurred with home-manager on debian
Derivation
 build script:
```bash
target=$out''\''/kbfs.service'\'''
mkdir -p "$(dirname "$target")"

if [ -e "$textPath" ]; then
  mv "$textPath" "$target"
else
  echo -n "$text\" > "$target"
fi

eval "$checkPhase"

(test -n "$executable" && chmod +x "$target") || true
```
See derivation attached
[kbfs.service.drv.txt](https://github.com/NixOS/nixpkgs/files/8429946/kbfs.service.drv.txt)

### Notify maintainers
Maintainer pings
cc @Avaq @carlsverre @np @rvolosatovs @Br1ght0ne @kf5grd @kalbasit

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.28, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-21.11.334821.d887ac7aee9"`
 - channels(dylan): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167570
