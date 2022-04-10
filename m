From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: builder ... failed to produce output path for output 'out' when building sytemd service
Date: Sun, 10 Apr 2022 08:56:47 +0000
Message-ID: <168112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168112
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Failed to run `home-manager switch` after a recent update of unstable channel.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Write the `~/.config/nixpkgs/home.nix` as
```nix
{ config, pkgs, lib, ... }:
{
  services.syncthing.enable = true;
}
```
2. run `sudo nix-channel --update` (use the unstable channel already)
3. run `home-manager switch`
4. the command fails

### Expected behavior
A clear and concise description of what you expected to happen.
`home-manager switch` should succeed

### Screenshots
If applicable, add screenshots to help explain your problem.
```bash
$> home-manager switch
these 5 derivations will be built:
  /nix/store/f6iwzrkq6rg09dsikacgbsx3d0vbzv7p-syncthing.service.drv
  /nix/store/s5ifpdjzvgjgk0ar45ji25qmqa2d7p5k-home-manager-files.drv
  /nix/store/xg49zr9ajsp78sv0ca58b3q8zzxkhg2v-home-manager-path.drv
  /nix/store/xhlbc1ps2bdsp0bv1n0km42z1587si2y-activation-script.drv
  /nix/store/rxj2kqdhwppkmym8rk0qgfpyzrs82d2x-home-manager-generation.drv
building '/nix/store/xg49zr9ajsp78sv0ca58b3q8zzxkhg2v-home-manager-path.drv'...
building '/nix/store/f6iwzrkq6rg09dsikacgbsx3d0vbzv7p-syncthing.service.drv'...
error: builder for '/nix/store/f6iwzrkq6rg09dsikacgbsx3d0vbzv7p-syncthing.service.drv' failed to produce output path for output 'out' at '/nix/store/f6iwzrkq6rg09dsikacgbsx3d0vbzv7p-syncthing.service.drv.chroot/nix/store/nl2j77idmwyph3v6mnlz3niqjb9dnajd-syncthing.service'
error: 1 dependencies of derivation '/nix/store/s5ifpdjzvgjgk0ar45ji25qmqa2d7p5k-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rxj2kqdhwppkmym8rk0qgfpyzrs82d2x-home-manager-generation.drv' failed to build
```
### Additional context
Add any other context about the problem here.
Running `nix-build --verbose /nix/store/f6iwzrkq6rg09dsikacgbsx3d0vbzv7p-syncthing.service.drv` also fails and give the same error message.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 sudo nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05pre366144.bc4b9eef3ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(user): `"nixos-21.11"` #<- yes I have different channels for the mult-user and pre-user config. I think this is not the reason of this error
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168112
