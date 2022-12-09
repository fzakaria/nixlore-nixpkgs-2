From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbmuxd: Ability to change package
Date: Fri, 09 Dec 2022 10:54:41 +0000
Message-ID: <204964.rc1044330444@nixpkgs.nixlore.dev>
In-Reply-To: <204964.rc1043809337@nixpkgs.nixlore.dev>
References: <204964@nixpkgs.nixlore.dev> <204964.rc1043809337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204964#discussion_r1044330444
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/usbmuxd.nix b/nixos/modules/services/hardware/usbmuxd.nix
> @@ -39,6 +40,15 @@ in
> [...]
>        '';
>      };
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.usbmuxd;
> +      defaultText = literalExpression "pkgs.usbmuxd";
> +      description = lib.mdDoc "Which package to use for the usbuxd daemon.";

Oh good point, fixed it :)
