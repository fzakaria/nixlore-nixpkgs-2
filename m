From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{startx,xserver,sx}: make it possible to use both a gui dm
Date: Wed, 10 Nov 2021 23:21:24 +0000
Message-ID: <131416.c965832861@nixpkgs.nixlore.dev>
In-Reply-To: <131416@nixpkgs.nixlore.dev>
References: <131416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131416#issuecomment-965832861
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand this right, @KreyKen wants to do something like this:
> 
> ```nix
> {
>   services.xserver = {
>     enable = true;
>     desktopManager.xfce.enable = true;
>     displayManager.lightdm.enable = false;
>     displayManager.gdm.enable = true;
>   };
> }
> ```
> 
> this works with this patch, but enabling both startx and a generic display manager doesn't:
> 
> ```nix
> {
>   services.xserver = {
>     enable = true;
>     displayManager.startx.enable = true;
>     displayManager.lightdm.enable = true;
>     desktopManager.xfce.enable = true;
>   };
> }
> ```
> 
> this results in `display-manager.service` being masked and unusable.
> 
> Another problem is that now if you don't enable a display manager:
> 
> ```nix
> {
>   services.xserver = {
>     enable = true;
>     desktopManager.xfce.enable = true;
>     displayManager.lightdm.enable = false;
>   };
> }
> ```
> 
> the evaluation fails with a not very explicative error:
> 
> ```
> error: The option `services.xserver.displayManager.job.execCmd' is used but not defined.
> (use '--show-trace' to show detailed location information)
> ```
> 
> so, you should add an assertion to check that at least one display manager has been configured.

those issues should be fixed now
```
    # error: The option `services.xserver.displayManager.job.execCmd' is used but not defined.
    services.xserver.displayManager.job.execCmd =
      mkIf (config.systemd.services.display-manager.enable == false) (mkDefault "");
```
could be avoided by making defining the `systemd.services.display-manager` conditional with mkIf but im not sure what effects that will have.
