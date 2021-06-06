From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Sun, 06 Jun 2021 17:20:45 +0000
Message-ID: <125979.rc646161895@nixpkgs.nixlore.dev>
In-Reply-To: <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r646161895
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -925,29 +874,16 @@ def join_all() -> None:
> [...]
> -    for machine in machines:
> -        if machine.is_up():
> -            machine.execute("sync")
> +        test_script()
> +        # TODO: Collect coverage data
> +        for machine in machines:
> +            if machine.is_up():
> +                machine.execute("sync")

1. Does this actually do something, here? (machines have already finished the tests) -- might have been a legacy code smell.
2. Do we want to also call `join_all()`, here?
