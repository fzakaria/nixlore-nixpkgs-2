From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Run ptpython REPL at global scope
Date: Wed, 24 Mar 2021 19:33:35 +0000
Message-ID: <111486.rc600817598@nixpkgs.nixlore.dev>
In-Reply-To: <111486.rc599927532@nixpkgs.nixlore.dev>
References: <111486@nixpkgs.nixlore.dev> <111486.rc599927532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111486#discussion_r600817598
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -900,7 +900,7 @@ def run_tests() -> None:
>                  traceback.print_exc()
>                  sys.exit(1)
>      else:
> -        ptpython.repl.embed(locals(), globals())
> +        ptpython.repl.embed(globals())

I just think we already mistakenly confused locals and globals (by relying on the number of arguments), and being a bit more descriptive in what we actually pass here as what wouldn't hurt. How things are handled if only one argument is passed isn't described anywhere in the function docstring either. Just using a subtle `globals=` makes it clear.
