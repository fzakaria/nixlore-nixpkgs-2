From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Sun, 06 Jun 2021 19:21:05 +0000
Message-ID: <125992.rc646175886@nixpkgs.nixlore.dev>
In-Reply-To: <125992.patch.db614e11d672@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev> <125992.patch.db614e11d672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#discussion_r646175886
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -958,6 +949,37 @@ def subtest(name: str) -> Iterator[None]:
> [...]
> +    general_symbols = dict(
> +        os=os,
> +        log=globals().get("log"),  # extracting those symbol keys
> +        machines=globals().get("machines"),  # without being initialized
> +        start_all=start_all,
> +        create_machine=create_machine,
> +        # run_tests=run_tests,
> +        # join_all=join_all,

`rg` in the whole of nixpkgs didn't yield any usage.
