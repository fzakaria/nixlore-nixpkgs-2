From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Connman module does not work
Date: Sat, 05 Nov 2022 19:45:22 +0000
Message-ID: <199753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199753
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When setting `services.connman.enable = true;`, it is impossible to use connmanctl to connect to a wifi network. (Didn't try wired.)

### Steps To Reproduce

1. setting configuration.nix:
```nix
  services.connman = {
    enable = true;
    enableVPN = false;
    package = pkgs.connmanFull;
    wifi.backend = "wpa_supplicant";
  };
```
2. run `nixos-rebuild boot --flake ...`
3. reboot
4. connmanctl scan wifi

The last command says `Error /net/connman/technology/wifi: Not supported`.

And it becomes impossible to connect without rollback to my old networkmanager configuration.

### Expected behavior

The commands should list and recognize wifi networks.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@matejc

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.76, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-21.03pre243434.e0759a49733, nixos-20.03-20.03.2964.252bfe01075, nixos-unstable-21.03pre243434.e0759a49733"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199753
