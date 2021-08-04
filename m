From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Wed, 04 Aug 2021 19:55:47 +0000
Message-ID: <125979.rc682915956@nixpkgs.nixlore.dev>
In-Reply-To: <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r682915956
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -965,6 +951,28 @@ def serial_stdout_off() -> None:
> [...]
> +                if nargs is not None and (nargs.isdigit() or nargs in ["*", "+"]):
> +                    default = os.environ[envvar].split()
> +                else:
> +                    default = os.environ[envvar]
> +        if required and default:
> +            required = False
> +        super(EnvDefault, self).__init__(
> +            default=default, required=required, nargs=nargs, **kwargs

It would be nice to add the default value if it exists. When executing `./result/bin/nixos-test-driver --help`, it would make explicit some values are already defined.
Otherwise, the script behavior is difficult to understand.
