From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add support for multiple configuration in different files
Date: Thu, 13 Jul 2023 16:26:06 +0000
Message-ID: <243271.rc1262795321@nixpkgs.nixlore.dev>
In-Reply-To: <243271.patch.2d3bf20086bf@nixpkgs.nixlore.dev>
References: <243271@nixpkgs.nixlore.dev> <243271.patch.2d3bf20086bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243271#discussion_r1262795321
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -35,24 +32,64 @@ in
> [...]
> +            {
> +              ids = ''
> +                [ids]
> +                ${concatStringsSep "\n" options.ids}
> +              '';
> +              passAsFile = [ "ids" ];
> +            } ''
> +            cat $idsPath <(echo) ${settingsFormat.generate "keyd-${name}.conf" options.settings} >$out

This looks a bit complicated.

Maybe I miss something, but I do not understand why `ids` is not in `settings`. Putting `ids` into `settings` makes generating config files much easier.

Turning a list to a space-separated string can be done in the `apply` of `mkOption`.
