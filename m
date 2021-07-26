From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{startx,xserver,sx}: make it possible to use both a gui dm
Date: Mon, 26 Jul 2021 06:56:34 +0000
Message-ID: <131416.rc676337400@nixpkgs.nixlore.dev>
In-Reply-To: <131416.patch.670f5474b955@nixpkgs.nixlore.dev>
References: <131416@nixpkgs.nixlore.dev> <131416.patch.670f5474b955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131416#discussion_r676337400
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -586,8 +586,9 @@ in
>        let dmconf = cfg.displayManager;
>            default = !(dmconf.gdm.enable
>                      || dmconf.sddm.enable
> -                    || dmconf.xpra.enable );
> -      in mkIf (default) true;
> +                    || dmconf.xpra.enable
> +                    || dmconf.startx.enable);
> +      in mkIf (default) mkDefault true;

```suggestion
      in mkIf (default) (mkDefault true);
```
