From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modprobe: add boot.initrd.extraModprobeConfig option
Date: Thu, 11 Nov 2021 13:19:17 +0000
Message-ID: <145013.rc747492191@nixpkgs.nixlore.dev>
In-Reply-To: <145013.patch.1c58cdbeed88@nixpkgs.nixlore.dev>
References: <145013@nixpkgs.nixlore.dev> <145013.patch.1c58cdbeed88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145013#discussion_r747492191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
> @@ -50,6 +67,10 @@ with lib;
>          '')}
>          ${config.boot.extraModprobeConfig}
>        '';
> +    environment.etc."modprobe.d/nixos-initrd.conf".text =
> +      ''
> +        ${config.boot.initrd.extraModprobeConfig}
> +      '';

```suggestion
    environment.etc."modprobe.d/nixos-initrd.conf".text = ''
      ${config.boot.initrd.extraModprobeConfig}
    '';
```
