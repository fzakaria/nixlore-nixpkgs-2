From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 00:28:02 +0000
Message-ID: <108625.rc553034497@nixpkgs.nixlore.dev>
In-Reply-To: <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev> <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#discussion_r553034497
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -113,22 +148,42 @@ in {
> [...]
> +          lon=${toString lcfg.longitude}
> +        ''
> +        else "";
> +      fadeString = if cfg.fade then "1" else "0";
> +      sectionString = if strings.hasInfix "gammastep" cfg.executable
> +        # https://gitlab.com/chinstrap/gammastep/-/commit/1608ed61154cc652b087e85c4ce6125643e76e2f
> +        then "[general]"
> +        else "[redshift]";

Not really necessary since `gammastep` still supports `[redshift]`, but this avoids a warning at startup.
