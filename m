From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Sun, 02 Jan 2022 14:38:14 +0000
Message-ID: <146905.rc777218354@nixpkgs.nixlore.dev>
In-Reply-To: <146905.patch.793a2f50f13f@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev> <146905.patch.793a2f50f13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#discussion_r777218354
X-GitHub-Login: tfc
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

i am not sure how `fun` can be `None` if its type annotation says it's `Callable` - can this check be simply removed?
