From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/busylight: init
Date: Thu, 27 Jul 2023 06:58:28 +0000
Message-ID: <245412.rc1275815304@nixpkgs.nixlore.dev>
In-Reply-To: <245412.patch.058721960fd0@nixpkgs.nixlore.dev>
References: <245412@nixpkgs.nixlore.dev> <245412.patch.058721960fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245412#discussion_r1275815304
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/busylight/default.nix b/pkgs/development/python-modules/busylight/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace pyproject.toml \
> +    --replace "poetry.masonry" "poetry.core.masonry" \
> +    --replace 'loguru = "^0.6.0"' 'loguru = ">=0.6,<0.8"' \
> +    --replace 'hidapi = "^0.13.1"' 'hidapi = "^0.14.0"' \
> +    --replace 'typer = "^0.7.0"' 'typer = "^0.9.0"'

How about using `pythonRelaxDepsHook` here?
