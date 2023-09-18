From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl cannot find keyboard mapping list
Date: Mon, 18 Sep 2023 09:19:16 +0000
Message-ID: <254523.c1723038356@nixpkgs.nixlore.dev>
In-Reply-To: <254523@nixpkgs.nixlore.dev>
References: <254523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254523#issuecomment-1723038356
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while trying to figure this out I found this issue (https://github.com/NixOS/nixpkgs/issues/19629) and apparently you have to set

`services.xserver.exportConfiguration = true;`

which is what I tried to do. But then, thanks to my selection of desktop and windowmanager, I got

```
The option `services.xserver.exportConfiguration' has conflicting definition values:
       - In `./desktop.nix': true
       - In `./nixpkgs/nixos/modules/services/x11/extra-layouts.nix': false
```

apparently extra-layout sets it to

```
services.xserver = {
      xkbDir = "${xkb_patched}/etc/X11/xkb";
      exportConfiguration = config.services.xserver.displayManager.startx.enable
        || config.services.xserver.displayManager.sx.enable;
    };
```

apparently startx or sx is not enabled in my configuration. but I don't want to override it with `mkForce`, I want to enable it as `mkDefault`... so I think extra-layouts.nix should allow graceful overriding by being changed to:

```
exportConfiguration = lib.mkOtionDefault (config.services.xserver.displayManager.startx.enable
        || config.services.xserver.displayManager.sx.enable);
```

and maybe we need better documentation?
