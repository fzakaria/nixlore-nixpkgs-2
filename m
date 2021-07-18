From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Sun, 18 Jul 2021 15:11:33 +0000
Message-ID: <125979.rc671857278@nixpkgs.nixlore.dev>
In-Reply-To: <125979.rc646161895@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.rc646161895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r671857278
X-GitHub-Login: tfc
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

i would not call join_all here. the test author might decide to just let all machines run after the test ran through and then be killed by the exiting test driver. 

i would not call it a "code smell" that the script makes all machines `sync` before quitting, but i guess we also don't need it anymore as we stopped doing all kinds of things after the tests.
