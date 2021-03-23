From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Run ptpython REPL at global scope
Date: Tue, 23 Mar 2021 21:50:44 +0000
Message-ID: <111486.rc599981385@nixpkgs.nixlore.dev>
In-Reply-To: <111486.rc599927532@nixpkgs.nixlore.dev>
References: <111486@nixpkgs.nixlore.dev> <111486.rc599927532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111486#discussion_r599981385
X-GitHub-Login: andersk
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

If you expand a bit more of the diff context, you’ll see we already do `exec(tests, globals())` 6 lines above this; `exec` has [clearer documentation](https://docs.python.org/3/library/functions.html#exec) but works exactly the same way. I don’t see any other way a reader might think it would work? What comment do you suggest?
