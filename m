From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Wed, 22 Sep 2021 20:26:59 +0000
Message-ID: <126713.rc714284987@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc705698393@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc705698393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r714284987
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -1055,44 +1297,20 @@ def test_symbols() -> Dict[str, Any]:
> [...]
> +
> +    if args.interactive:
> +        ptpython.repl.embed(driver.test_symbols(), {})
> +    else:
> +        tic = time.time()
> +        driver.start_all()
> +        driver.run_tests()
> +        driver.join_all()

I removed these calls in a fixup commit.
