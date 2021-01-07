From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 00:56:59 +0000
Message-ID: <108625.rc553049615@nixpkgs.nixlore.dev>
In-Reply-To: <108625.rc553031974@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev> <108625.rc553031974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#discussion_r553049615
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

@sumnerevans Does it merge the map too :thinking: ? Like:

```nix
{
  foo =  {
    bar = "1";
    qux = "1";
  };
  foo = {
    baz = "2";
    qux = "3";
  };
}
```

```
[foo]
bar = "1"
baz = "2"
qux = "3"
```

?

If yes, this is perfect. If not, probably still better than what I am doing right now.
