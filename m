From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Wed, 21 Jul 2021 15:32:32 +0000
Message-ID: <125979.rc674086451@nixpkgs.nixlore.dev>
In-Reply-To: <125979.rc671855878@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.rc671855878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r674086451
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -980,18 +984,50 @@ def subtest(name: str) -> Iterator[None]:
> [...]
> +    )
> +    arg_parser.add_argument(
> +        "--vlans",
> +        action=EnvDefault,
> +        envvar="vlans",
> +        nargs="*",
> +        help="vlans to span by the driver",
> +    )

`metavar` argument to `arg_parser.add_argument` fortunately does exactly this. :smile:
