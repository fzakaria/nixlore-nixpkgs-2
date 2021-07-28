From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Wed, 28 Jul 2021 11:18:58 +0000
Message-ID: <125979.rc678207911@nixpkgs.nixlore.dev>
In-Reply-To: <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r678207911
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -986,18 +994,52 @@ def subtest(name: str) -> Iterator[None]:
> [...]
> +        action=EnvDefault,
> +        envvar="startScripts",
> +        nargs="*",
> +        help="start scripts for participating virtual machines",
> +    )
> +    arg_parser.add_argument(
> +        "--vlans",
> +        metavat="VLAN",

did you test the code? i just tried to run a test and got the python parser choke on `metavat`.
