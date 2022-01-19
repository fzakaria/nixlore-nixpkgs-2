From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to upgrade caused by `gnome.vte`
Date: Wed, 19 Jan 2022 02:13:53 +0000
Message-ID: <155549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155549
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Failed to upgrade with `nixos-rebuild boot --upgrade` in unstable channel.

### Steps To Reproduce
Steps to reproduce the behavior:
```
sudo nixos-rebuild boot --upgrade
```
### Expected behavior
The upgrading should be proceeded normally

### Screenshots
```
$> sudo nixos-rebuild boot --upgrade
unpacking channels...
building Nix...
building the system configuration...
trace: warning: findutils locate does not support pruning by directory component
error: The ‘gnome.vte’ alias was removed on 2022-01-13. Please use ‘pkgs.vte’ directly.
(use '--show-trace' to show detailed location information)
```
### Additional context
Even though I had already removed all `gnome`-related items in my `/etc/nixos/configuration.nix`

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ sudo nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre346355.d5dae6569ea"`
 - channels(astrojhgu): `"android, nixos-21.11pre329341.9e70e9f732f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155549
