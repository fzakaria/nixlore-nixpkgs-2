From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 19 Jun 2023 13:14:13 +0000
Message-ID: <234615.rc1234048591@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1233758275@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1233758275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1234048591
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,182 @@
> [...]
> +        )
>        )
> -    ) + ''
> -      ${pkgs.dconf}/bin/dconf update $out/db
> -    '';
> +      { v = locks; }).v;
> +
> +  # Generate dconf DB from attrset and keyfiles

Do you mean adding it to the comment?
