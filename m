From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config generates double entry preventing me from rebuilding
Date: Thu, 04 Aug 2022 19:52:38 +0000
Message-ID: <185151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185151
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I run sudo nixos-generate-config I get
```
ERROR: Not a Btrfs filesystem: Invalid argument
ERROR: Not a Btrfs filesystem: Invalid argument
writing /etc/nixos/hardware-configuration.nix...
warning: not overwriting existing /etc/nixos/configuration.nix
```
then the resulting file is

[hardware-configuration.txt](https://github.com/NixOS/nixpkgs/files/9262837/hardware-configuration.txt)

the store is now duplicate
```
  fileSystems."/nix/store" =
    { device = "/nix/store";
      fsType = "none";
      options = [ "bind" ];
    };

  fileSystems."/nix/store" =
    { device = "/nix/store";
      fsType = "none";
      options = [ "bind" ];
    };
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. sudo nixos-generate-config
2. sudo nixos-rebuild switch will fail due to duplicate store entry

### Expected behavior
nixos-generate-config should never generate an invalid config

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.56, NixOS, 22.05 (Quokka), 22.05.2019.d9536b9b1e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185151
