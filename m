From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: allow arbitrary yaml functions
Date: Tue, 02 Jun 2020 06:18:50 +0000
Message-ID: <89337.rc433643894@nixpkgs.nixlore.dev>
In-Reply-To: <89337.patch.da6b277f9698@nixpkgs.nixlore.dev>
References: <89337@nixpkgs.nixlore.dev> <89337.patch.da6b277f9698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89337#discussion_r433643894
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -13,7 +13,7 @@ let
>      ${pkgs.remarshal}/bin/json2yaml -i ${configJSON} -o $out
>      # Hack to support secrets, that are encoded as custom yaml objects,
>      # https://www.home-assistant.io/docs/configuration/secrets/
> -    sed -i -e "s/'\!secret \(.*\)'/\!secret \1/" $out
> +    sed -i -e "s/'\!\([^[:space:]]\+\) \(.*\)'/\!\1 \2/" $out

I wonder if we should allow to escape `\!` at the beginning of a string:

```suggestion
    sed -i -e "s/'\!\(([a-z_]\+\) \(.*\)'/\!\1 \2/;s/^\!\!/\!/;" $out
```

untested, but hopefully comprehensible.
