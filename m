From: "Deiru2k" <Deiru2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No title bars in KDE
Date: Sat, 17 Dec 2022 10:58:22 +0000
Message-ID: <205880.c1356181262@nixpkgs.nixlore.dev>
In-Reply-To: <205880@nixpkgs.nixlore.dev>
References: <205880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205880#issuecomment-1356181262
X-GitHub-Login: Deiru2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here.

```
[user@system:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 22.11 (Raccoon), 22.11.964.0152de25d49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11, unstable"` // Unstable is used for some ad-hoc packages, system is built from 22.11
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
Relevant config options

```
  environment.variables = {
    QT_QPA_PLATFORMTHEME = "qt5ct";
  };

  services.xserver.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.displayManager.sddm.enable = true;
```

This bug appeared after I switched from 22.05 to 22.11 channel and upgraded the system.

[EDIT]
Some cursory search for the same issue in other distros revealed that launching `kwin_x11` manually (I launched it from a konsole session) seemed to fix the problem and bring back titlebars. Perhaps sddm is misconfigured by default?
