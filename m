From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Sun, 02 Jan 2022 16:08:16 +0000
Message-ID: <146905.rc777228124@nixpkgs.nixlore.dev>
In-Reply-To: <146905.rc777218354@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev> <146905.rc777218354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#discussion_r777228124
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/polling_condition.py b/nixos/lib/test-driver/test_driver/polling_condition.py
> @@ -0,0 +1,90 @@
> [...]
> +            if this_machine.fail_early():  # type: ignore
> +                raise PollingConditionFailed("Action interrupted early...")
> +
> +            return fun_(*args, **kwargs)
> +
> +        return wrapper
> +
> +    if fun is None:

Yeah, probably could, the intended usage was to allow `@coopmulti(machine=...)` for non-bound methods, not sure if that's a use-case we should support. If we do, it should be `fun: Optional[Callable]`. If we don't, the whole `machine` argument can be removed.
