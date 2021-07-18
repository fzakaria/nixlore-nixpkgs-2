From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Sun, 18 Jul 2021 15:00:57 +0000
Message-ID: <125979.rc671855878@nixpkgs.nixlore.dev>
In-Reply-To: <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r671855878
X-GitHub-Login: tfc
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

when running the script with `--help`, it explains this parameter like `--clans [VLANS [VLANS ...]]`.
This looks a bit misleading, as it reads like each placeholder keeps a list of vlans. it might be more comprehensible if it was like `--vlans [VLAN [VLAN ...]]`.

The same applies to `--start-scripts`. It might be like a little nitpick here, but if there is a way to make the help text more comprehensible, we should do that.
