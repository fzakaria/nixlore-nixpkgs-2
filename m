From: "marmolak" <marmolak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-upgrade service doesn't start
Date: Wed, 26 Jul 2023 11:11:22 +0000
Message-ID: <245522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245522
X-GitHub-Login: marmolak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have this config:
```
  system.autoUpgrade.enable = true;
  nix = {
    settings = {
      auto-optimise-store = true;
      experimental-features = lib.mkDefault [ "nix-command" "flakes" ];
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
    # Free up to 1GiB whenever there is less than 100MiB left.
    extraOptions = ''
      min-free = ${toString (100 * 1024 * 1024)}
      max-free = ${toString (1024 * 1024 * 1024)}
    '';
  };
```
But update service won't start.
```
Jul 26 12:12:26 hawat systemd[1]: Starting NixOS Upgrade...
Jul 26 12:12:26 hawat nixos-upgrade-start[1600199]: unpacking channels...
Jul 26 12:12:26 hawat nixos-upgrade-start[1600206]: error: unrecognised flag '--no-build-output'
Jul 26 12:12:26 hawat nixos-upgrade-start[1600206]: Try 'nix --help' for more information.
Jul 26 12:12:26 hawat systemd[1]: nixos-upgrade.service: Main process exited, code=exited, status=1/FAILURE
Jul 26 12:12:26 hawat systemd[1]: nixos-upgrade.service: Failed with result 'exit-code'.
Jul 26 12:12:26 hawat systemd[1]: Failed to start NixOS Upgrade.
```
Which removes one cool feature.
ZFS is enabled and used as a fs for /.

### Steps To Reproduce
Steps to reproduce the behavior:
1. configure nixos with system.autoUpgrade.enable = true;
2. try to start: systemctl restart nixos-upgrade
3. No profit.

### Expected behavior
Updates which works

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
``` 
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.05 (Stoat), 23.05.20230701.0de8605`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245522
