From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 00:24:03 +0000
Message-ID: <108625.rc553031974@nixpkgs.nixlore.dev>
In-Reply-To: <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev> <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#discussion_r553031974
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -92,12 +119,20 @@ in {
> [...]
> +        ; Will be applied in "[redshift]" section
> +        elevation-high=3
> +        elevation-low=-6
> +
> +        ; Using another section
> +        [randr]
> +        screen=0
> +      '';

I am not sure if this is the best way to do it. I think that maybe accepting a map, something like:

```nix
{
  randr = {
    screen = "0";
  };
}
```

Maybe would be better but probably way more complicated (I don't have a clue on how to implement this in Nix). Also I don't know what to do in the conflict cases (`{ redshift = { ... }` since there is already a `[redshift]` section).
