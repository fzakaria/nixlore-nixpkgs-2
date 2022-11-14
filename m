From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generations-dir: Improve symlinking in `/boot`
Date: Mon, 14 Nov 2022 02:03:16 +0000
Message-ID: <198728.rc1021017441@nixpkgs.nixlore.dev>
In-Reply-To: <198728.rc1020104151@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev> <198728.rc1020104151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728#discussion_r1021017441
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
> @@ -47,6 +47,28 @@ in
>          '';
>        };
>  
> +      copyDefault = mkOption {
> +        default = versionOlder config.system.stateVersion "22.11";
> +        defaultText = literalMD ''
> +          `false` (or `true` for `system.stateVersion` older than 22.11)
> +        '';

Switched this to the literal expression.
