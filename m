From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Natron broken in 20.09
Date: Fri, 06 Nov 2020 18:43:22 +0000
Message-ID: <103029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103029
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It's impossible to install natron as the package is marked as broken.

**To Reproduce**
Steps to reproduce the behavior:
1. add natron to systemPackages
2. rebuild

**Expected behavior**
Package added to system as usual

**Screenshots**
```
[nix@nixos:~]$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
error: --- ThrownError --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
Package ‘natron-2.1.9’ in /nix/store/h56h9jaa88b5mhwmg7hqn2w426ljg63c-nixos-20.09.1469.13d0c311e3a/nixos/pkgs/applications/video/natron/default.nix:118 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

**Notify maintainers**
@puffnfresh 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.16, NixOS, 20.09.1469.13d0c311e3a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20201020_e0ca98c`
 - channels(root): `"nixos-20.09.1469.13d0c311e3a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103029
