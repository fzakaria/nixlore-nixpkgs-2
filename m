From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some systemd timers don't start until systemd restart
Date: Sat, 05 Nov 2022 15:32:06 +0000
Message-ID: <199708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199708
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have set `autoUpgrade.dates = "04:00"`, and also set `WakeSystem` to be true, but my laptop wakes up from suspend at 04:00, does nothing, and goes back to sleep ([journal](https://paste.rs/eOB)). I have overwritten its `script`, but the same thing happens for nix-gc so I doubt that's the cause. The timer doesn't fire even when I turn on my machine, it only fires when I run 'nixos-rebuild/switch-to-configuration switch', which reloads systemd services, I tried omitting `WakeSystem` and/or setting `persistent` to `false`, also rebooted my system several times, none of which fixed the issue.

Here is my config: [nix-gc](https://github.com/figsoda/dotfiles/blob/55cbfcf0951de2b17d5606674e41ee5615e225f2/lib/nix.nix#L7-L11) [nixos-upgrade](https://github.com/figsoda/dotfiles/blob/55cbfcf0951de2b17d5606674e41ee5615e225f2/lib/misc.nix#L85-L88)  [systemd](https://github.com/figsoda/dotfiles/blob/55cbfcf0951de2b17d5606674e41ee5615e225f2/lib/services.nix#L56-L70). I don't know if bug is specific to my config.

This is the last auto upgrade that worked: https://github.com/figsoda/dotfiles/commit/a1b0df36811ddaf3195da7d6b208a9741bebc8bc, I skimmed through the nixpkgs diff (https://github.com/nixos/nixpkgs/compare/32096899af23d49010bd8cf6a91695888d9d9e73...db25c4da285c5989b39e4ce13dea651a88b7a9d4) but nothing in particular caught my eye. It could also because I have rebooted my machine after this commit and some things have changed, so the issue could have been introduced before 32096899af23d49010bd8cf6a91695888d9d9e73.

All my other systemd timers (fstrim, logrotate, and systemd-tmpfiles-clean) seems to be working fine atm, so It might be because of some incompatibility between the specific modules (system.autoUpgrade and nix.gc.automatic) and systemd

### Expected behavior
nixos-upgrade.timer to fire at 04:00 and upgrade my system

### Additional Context
I am using ROG Zephryus G14 with the nixos-hardware module 

### Notify maintainers
@NixOS/systemd 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.6, NixOS, 22.11 (Raccoon), 22.11.20221103.a2a7775`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/brqf6qdrsq5s3k0siv47wbgrgz1i9dxz-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199708
