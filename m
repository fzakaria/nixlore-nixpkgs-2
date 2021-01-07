From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 01:13:18 +0000
Message-ID: <108625.rc553053977@nixpkgs.nixlore.dev>
In-Reply-To: <108625.rc553031974@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev> <108625.rc553031974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#discussion_r553053977
X-GitHub-Login: sumnerevans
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

I think that the Nix `//` operator should do that... Like:
```
{
  foo =  {
    bar = "1";
    qux = "1";
  };
} // {
  foo = {
    baz = "2";
    qux = "3";
  };
}
```

then you can just write that using the `toINI` function. Not at my Nix computer (on my work computer right now), but I think that something like that should work.
