From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Journalctl spam with 1/sec 'cupsd[1394]: Expiring subscriptions'
Date: Sat, 08 Oct 2022 12:32:40 +0000
Message-ID: <195090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195090
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `journalctl`
2. Observe lines of the form 'cupsd[1394]: Expiring subscriptions' continuously once per second since boot.
3. ...

### Expected behavior
No log spam.

### Additional context

Here is my NixOS configuration which I could identify as 'obviously' relating to printing. So far as I know, printing and scanning work fine.
```nix
{
  services.printing.enable = true;
  services.printing.drivers = [ pkgs.hplip pkgs.hplipWithPlugin ];
  services.avahi.enable = true;
  services.avahi.nssmdns = true;

  networking.firewall.allowedUDPPorts = [
    427
    5353
  ];

  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "hplip"
  ];
}
```
### Notify maintainers

cc @matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@hostname]# nix run nixpkgs#nix-info -- -m
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:9:

            1| (import <nixpkgs> {}).stdenv.hostPlatform.system
             |         ^
(use '--show-trace' to show detailed location information)
 - system: `0`
 - host os: `Linux 5.19.9, NixOS, 22.05 (Quokka), 22.05.20220925.72783a2`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`

```
Note, I'm using flakes and don't have any channels configured.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195090
