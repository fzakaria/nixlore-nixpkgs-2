From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Sun, 02 Jan 2022 21:53:29 +0000
Message-ID: <146905.rc777257505@nixpkgs.nixlore.dev>
In-Reply-To: <146905.rc777218354@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev> <146905.rc777218354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#discussion_r777257505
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

Actually it can be done a lot nicer _without_ `coopmulti`, logic is a lot simpler now and things are closer to where'd you expect them now
