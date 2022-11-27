From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to upgrade due to click-8.1.3 not supported for interpreter python 2.7
Date: Sun, 27 Nov 2022 06:41:30 +0000
Message-ID: <203198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203198
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm runnig NixOS and am trying to upgrade to 22.11 channel. However, I get this error message:
```console
$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
error: click-8.1.3 not supported for interpreter python2.7
```
The trace does not appear to be helpful. I don't direclty depend on `click` so I'm not sure what's causing my build to fail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ```sudo nix-channel --add https://nixos.org/channels/nixos-22.11 nixos && sudo nix-channel --update```
2. ```sudo nixos-rebuilt switch```
### Expected behavior
Upgrade my system without errors.

### Notify maintainers

@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 22.05 (Quokka), 22.05.2199.478f3cbc844`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.11, nixpkgs-unstable"`
 - channels(j-hui): `"nixpkgs-unstable-22.05pre344968.8928525bd8b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203198
