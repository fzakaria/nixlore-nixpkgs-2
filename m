From: "muni-corn" <muni-corn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krita crashing with "No GSettings schemas are installed on the system"
Date: Wed, 16 Nov 2022 14:38:55 +0000
Message-ID: <201498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201498
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to change my image's background color by going to `Image > Image Background Color and Transparency...`, Krita crashes with this message:

```
(krita:14080): GLib-GIO-ERROR **: 08:20:46.673: No GSettings schemas are installed on the system
fish: Job 1, 'krita' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

### Steps To Reproduce

Steps to reproduce the behavior:
1. Start `krita` from the command line
2. Open an image
3. From the `Image` menu in the menu bar, select `Image Background Color and Transparency...`
4. Crash

### Expected behavior

No crash. A color picker should appear.

### Additional context

Krita is installed with `home-manager` and I am running swaywm. I've tried installing `gsettings-desktop-schemas` in both my home configuration and system configuration to no avail.

### Notify maintainers

@abbradar @sifmelcara @nek0 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.76, NixOS, 22.11 (Raccoon), 22.11.20221105.3bacde6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(harrison): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201498
