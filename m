From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't change screen resolutions in Plasma
Date: Tue, 21 Jun 2022 01:38:17 +0000
Message-ID: <178393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178393
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Can't change screen resolutions in Plasma.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS with Plasma
2. Attempt to change screen resolution

### Expected behavior
The screen resolution changes.

### Additional context

This happens on multiple machines, both laptops, on the Wayland session. When I open `systemsettings` and click on `Display & Monitor`, it spits out `kf.coreaddons: "Could not load plugin from kcm_kscreen: The shared library was not found."` in console, which makes me think it's something related to NixOS and pathing.

Suspiciously, both `$ kscreen-console config` and `$ kscreen-console outputs` are empty, and `$ kscreen-console monitor` reports nothing.

After changing the resolution, the refresh rate field in the GUI changes to something nonsensical, e.g.:

* 3546x2160 - 60Hz (original, good)
* 2560x1600 - 728501Hz
* 1920x1200 - 1293352Hz

This might be related to https://bugs.kde.org/show_bug.cgi?id=455477, but I'm not getting a crash.

I'm prepared to submit this upstream, if it's a non-NixOS issue.


### Logs

[systemsettings.log](https://github.com/NixOS/nixpkgs/files/8945019/systemsettings.log)


### Notify maintainers

@ttuegel @nyanloutre @peterhoeg 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.15, NixOS, 22.11 (Raccoon), 22.11.20220618.e0a4226`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178393
