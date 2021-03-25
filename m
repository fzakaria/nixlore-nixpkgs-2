From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Run ptpython REPL at global scope
Date: Thu, 25 Mar 2021 05:59:40 +0000
Message-ID: <111486.rc601075447@nixpkgs.nixlore.dev>
In-Reply-To: <111486.rc599927532@nixpkgs.nixlore.dev>
References: <111486@nixpkgs.nixlore.dev> <111486.rc599927532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111486#discussion_r601075447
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

Remember, the main bug wasn’t that the arguments were provided in the wrong order—it’s that two arguments were provided at all. The bug would still have been there, just with different variables, if the two arguments had been provided in the right order:
```pycon
>>> import ptpython
>>> a = 12
>>> def f(b):
...     ptpython.repl.embed(globals(), locals())
... 
>>> f(34)
>>> a
12
>>> (lambda: a)()
12
>>> b
34
>>> (lambda: b)()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "<stdin>", line 1, in <lambda>
NameError: name 'b' is not defined

name 'b' is not defined
```
It might have been less visible since we don’t actually need any of the locals from inside the function that called `embed`. But that’s just another way of saying that the correct solution is to avoid providing the caller’s `locals()` at all.

Now, if, in some hypothetical alternate reality, the `locals` and `globals` parameters of `embed` were swapped in `ptpython`, then in order for it to continue supporting one-argument calls, the swap would necessarily need to preserve the property that the *second* parameter defaults to the *first* parameter, *not* the property that the `locals` parameter defaults to the `globals` parameter.
```diff
-def embed(globals=None, locals=None, …):
+def embed(locals=None, globals=None, …):
     ...
-    locals = locals or globals
+    globals = globals or locals
     …
```
So `embed(globals())` would still do the right thing, while `embed(globals=globals())` would not. Therefore, even if we’re trying to be robust against counterfactual multiverse translocation, we really do want to provide the first argument here, not the `globals` argument.

This may explain why `exec(code, globals())` is idiomatic (see 6 lines above, and `2to3`’s translation of `exec code in globals()`) and `exec(code, globals=globals())` is not.

I understand the desire to find a subtle way to prevent this bug from happening in the future, but the best way to do that is to provide a correct call that can be referenced rather than an incorrect one. I’ll add a comment linking back here if it will help get this PR merged.
