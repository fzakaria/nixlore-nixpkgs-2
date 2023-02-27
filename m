From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ml-collections: 0.1.0 -> 0.1.1
Date: Mon, 27 Feb 2023 22:08:11 +0000
Message-ID: <218634.c1447188131@nixpkgs.nixlore.dev>
In-Reply-To: <218634@nixpkgs.nixlore.dev>
References: <218634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218634#issuecomment-1447188131
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python311 version is failing due to a dependency failing to build: 
```
error: builder for '/nix/store/nj5yjs1b38k1sjz6khiqz80bgvw3rv1x-python3.11-contextlib2-21.6.0.drv' failed with exit code 1;
       last 10 log lines:
       > Traceback (most recent call last):
       >   File "/build/contextlib2-21.6.0/test/test_contextlib.py", line 510, in test_typo_exit
       >     with mycontext():
       > TypeError: 'mycontext' object does not support the context manager protocol (missed __exit__ method)
       >
       > ----------------------------------------------------------------------
       > Ran 125 tests in 0.093s
       >
       > FAILED (errors=2)
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/nj5yjs1b38k1sjz6khiqz80bgvw3rv1x-python3.11-contextlib2-21.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/5j3999i6aqy6668s21557kbzx4rkmyyw-python3.11-ml-collections-0.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m4jchsp6ln79aqd8rbk1xnns590y2ylx-review-shell.drv' failed to build
```
