From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dota 2 fails to launch after recent update
Date: Mon, 20 Feb 2023 18:31:15 +0000
Message-ID: <217344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217344
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When attempting to launch Dota 2 via Steam a window pops up with this message:

> Failed to create an OpenGL context.
> Your graphics card must support at least OpenGL v3.1.

### Steps to reproduce

Add the following to your config:

```nix
programs.steam.enable = true;
```

1. Open Steam
2. Find Dota 2 in the UI
3. Click on PLAY

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 22.11 (Raccoon), 22.11.2643.0cf4274b5d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-unstable, vuizvui"`
 - channels(josh): `"release-22.11.tar.gz-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 - gpu: AMD Radeon RX 6600

## Additional Notes

- this setup has been working for months
- glxgears works
- I tried an old NixOS generation where the game was definitely working. It still fails the same way so I presume the root cause if from some Valve changes.
- found this in my logs:

```
Feb 20 19:25:23 themis xmonad[27327]: libGL error: MESA-LOADER: failed to open radeonsi: /usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/dri/radeonsi_dri.so: cannot open shared object file: No such file or directory (search paths /usr/lib/pressure-vessel/overrides/lib/x86_64-linux-gnu/dri:/usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/dri, suffix _dri)
Feb 20 19:25:23 themis xmonad[27327]: libGL error: MESA-LOADER: failed to open swrast: /usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/dri/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /usr/lib/pressure-vessel/overrides/lib/x86_64-linux-gnu/dri:/usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/dri, suffix _dri)
```

## Workaround

Thanks to @pongo1231 for [this](https://github.com/NixOS/nixpkgs/issues/216361#issuecomment-1435997142):

1. Open Steam
2. Find the "Steam Linux Runtime - Soldier" tool in your library.
3. Right click -> Properties -> Betas
4. Select the "previous_release" beta from the dropdown

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217344
