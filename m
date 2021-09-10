From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Fri, 10 Sep 2021 11:24:21 +0000
Message-ID: <126713.rc706103870@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc705698393@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc705698393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r706103870
X-GitHub-Login: tfc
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

please don't do this. let's keep the semantics, there is no need to change them in general and also there is no need to have semantic changes mixed with this MR.
