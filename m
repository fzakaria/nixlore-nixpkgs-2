From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Thu, 05 Aug 2021 06:55:12 +0000
Message-ID: <125979.rc683178700@nixpkgs.nixlore.dev>
In-Reply-To: <125979.rc682915956@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.rc682915956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r683178700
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

Note the test driver doesn't need anymore because of pep8:
```
-                kwargs["help"] = kwargs["help"] + f" (default from environment: {default})"
+                kwargs["help"] = (
+                    kwargs["help"] + f" (default from environment: {default})"
+                )
```

Would it be possible to also print the `testscript` default value?

I agree it would be better to print the default on a new line, but everything on one line is acceptable i think.
