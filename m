From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssmtp: add settings option
Date: Sat, 06 Jun 2020 22:12:07 +0000
Message-ID: <89662.rc436304629@nixpkgs.nixlore.dev>
In-Reply-To: <89662.patch.ad2330f642bb@nixpkgs.nixlore.dev>
References: <89662@nixpkgs.nixlore.dev> <89662.patch.ad2330f642bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89662#discussion_r436304629
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -142,25 +142,28 @@ in
> [...]
> +      let
> +        toStr = value:
> +          if value == true then "YES"
> +          else if value == false then "NO"
> +          else builtins.toString value
> +        ;
> +      in
> +        pkgs.writeText "ssmtp.conf" (concatStringsSep "\n" (mapAttrsToList (key: value: "${key}=${toStr value}") cfg.settings));

We can use `generators.toKeyValue` here, right?
