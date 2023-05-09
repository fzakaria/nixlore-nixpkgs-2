From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ryujinx: SDL motion input doesn't work
Date: Tue, 09 May 2023 18:46:14 +0000
Message-ID: <230927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230927
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ryujinx, due to using the SDL2 backend in order to communicate with the game controller, supports motion input (like the gyroscope) for the controllers that support it (like the Nintendo Switch Pro Controller).
However, when using Ryujinx built from nixpkgs, motion input doesn't work, as if the controller you are using doesn't support it (even if it does).
If instead you use Ryujinx downloaded from [the official website](https://ryujinx.org/download/), then motion input will work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Ryujinx;
2. Configure a controller that supports motion input, make sure that motion input is enabled;
3. Open a game that uses motion input;
4. Move the controller when the game requires it;

### Expected behavior
Moving the controller should have an effect in the game, which is what happens when downloading Ryujinx from the official website.

### Additional context
Tested on both GTK3 and Avalonia GUI.
I'm not talking about Cemuhook.

### Notify maintainers

@IvarWithoutBones @06kellyjac

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.12-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230503.0d373d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230927
