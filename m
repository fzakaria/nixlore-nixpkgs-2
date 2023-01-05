From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sound often muted on gnome+pipewire
Date: Thu, 05 Jan 2023 12:43:54 +0000
Message-ID: <209155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209155
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The sound is muted from time to time automatically on gnome+pipewire system

### Steps To Reproduce
Steps to reproduce the behavior:
1. set the pipewire as
```
services.pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      jack.enable = true;
      pulse.enable = true;
    };
```
2. `nixos-rebuild boot`
3. reboot
4. then the sound is randomly and automatically muted from time to time. Restart the pipewire service by `systemctl restart --user pipewire.service` can solve this problem temporarily before next random muting. Restarting `pipewire.socket` also fixes this problem temporarily.

### Expected behavior
The sound system should work normally.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The sound system works well before the latest update. However, I have not updated the system for about three months, so not sure which update caused this problem.

### Notify maintainers

@Kranzes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
Place your finger on the fingerprint reader
Failed to match fingerprint
Place your finger on the fingerprint reader
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 23.05 (Stoat), 23.05pre439146.0fc9fca9c8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209155
