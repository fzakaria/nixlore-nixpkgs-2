From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: fix eval error when source does not exist and source for `aarch64-darwin`
Date: Wed, 27 Apr 2022 18:54:30 +0000
Message-ID: <170509.rc860146086@nixpkgs.nixlore.dev>
In-Reply-To: <170509.rc859987645@nixpkgs.nixlore.dev>
References: <170509@nixpkgs.nixlore.dev> <170509.rc859987645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170509#discussion_r860146086
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
> @@ -1,10 +1,19 @@
> [...]
>    version = "0.107.6";
> -
> -  src = (import ./bins.nix { inherit fetchurl fetchzip; }).${stdenv.hostPlatform.system};
> +  src =
> +    if (builtins.elem system platforms) then
> +      sources.${system}
> +    else
> +      throw "Source for ${pname} is not available for ${system}";

Ooooh, I like that. I didn't know about `or` expressions. Doesn't seem to be well documented.

Changed.

(Note that I had to surround the `throw` expression in parens.)
