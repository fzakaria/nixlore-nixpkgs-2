From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Run ptpython REPL at global scope
Date: Tue, 23 Mar 2021 20:41:08 +0000
Message-ID: <111486.rc599927532@nixpkgs.nixlore.dev>
In-Reply-To: <111486.patch.7b33e9f68a46@nixpkgs.nixlore.dev>
References: <111486@nixpkgs.nixlore.dev> <111486.patch.7b33e9f68a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111486#discussion_r599927532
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

```suggestion
        ptpython.repl.embed(globals=globals())
```

if I read this correctly, we effectively previously ran this with `globals=locals(), locals=globals()`?
