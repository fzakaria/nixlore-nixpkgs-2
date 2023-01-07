From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prusa-slicer: fails to start
Date: Sat, 07 Jan 2023 12:52:12 +0000
Message-ID: <209471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209471
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Starting `prusa-slicer` (installed from `unstable`) yields the following error, followed by a termination:

```
[2023-01-07 13:47:22.275842] [0x00007fa11bd7eb40] [trace]   Initializing StaticPrintConfigs
An error occured while setting up locale.
You may need to reconfigure the missing locales, likely by running the "locale-gen" and "dpkg-reconfigure locales" commands.
PrusaSlicer will now terminate.

locale::facet::_S_create_c_locale name not valid
```

Edit: It seems like there may be something else wrong with my system. Am investigating.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `prusa-slicer` from `unstable` on NixOS 22.11
2. Run `prusa-slicer` in a terminal

### Expected behavior
Application should start successfully

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers
@thorstenweber83 @Moredread 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.1347.0bf3109eeb6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(sven): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

(Note: package is picked from unstable, *not* from the 22.11 branch)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209471
