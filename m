From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Fri, 06 Aug 2021 00:08:05 +0000
Message-ID: <125979.rc683861243@nixpkgs.nixlore.dev>
In-Reply-To: <125979.rc682915956@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.rc682915956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r683861243
X-GitHub-Login: blaggacao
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

I fixed the [format violation](https://github.com/NixOS/nixpkgs/compare/25a4282e3106f11979907a6a7bf23a033fdfea4c..fdd8b3df915b1e5cfeaf82ef69f25e586fbf1408).
