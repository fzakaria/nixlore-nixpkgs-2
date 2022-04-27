From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: fix eval error when source does not exist and source for `aarch64-darwin`
Date: Wed, 27 Apr 2022 16:12:25 +0000
Message-ID: <170509.rc859987645@nixpkgs.nixlore.dev>
In-Reply-To: <170509.patch.0384323c9d00@nixpkgs.nixlore.dev>
References: <170509@nixpkgs.nixlore.dev> <170509.patch.0384323c9d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170509#discussion_r859987645
X-GitHub-Login: SuperSandro2000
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

```suggestion
  src = sources.${system} or throw "Source for ${pname} is not available for ${system}";
```
