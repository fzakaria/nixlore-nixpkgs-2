From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Sat, 05 Nov 2022 12:59:47 +0000
Message-ID: <122547.c1304542299@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1304542299
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, quick question about this assertion:
> 
> https://github.com/NixOS/nixpkgs/blob/956f02d3b40f6441c2271221bb532b4a8eb74e3f/nixos/modules/services/system/dbus.nix#L107-L113
> 
> Why not enforce it down below instead?
> 
> ```nix
>     (mkIf brokerCfg.enable {
>       services.dbus.enable = false;
>       ...
>     })
> ```
> 
> Also, you may want to add `mkDefault` there too:
> 
> https://github.com/NixOS/nixpkgs/blob/9eb63516744fe913cc556b23439fe36db9c9c306/nixos/modules/services/misc/disnix.nix#L57

Not sure about the `disnix` module. Maybe @svanderburg wants to check if it works with `dbus-broker` first?
