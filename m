From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: always update config script on loongarch64-linux
Date: Tue, 02 May 2023 11:30:27 +0000
Message-ID: <229372.c1531308989@nixpkgs.nixlore.dev>
In-Reply-To: <229372@nixpkgs.nixlore.dev>
References: <229372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229372#issuecomment-1531308989
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this did not allow continuing further on my machine:

```
$ result/bin/nix-build -A stdenv
...
error: builder for '/nix/store/ssj4hqswsajhrywqr76gy3j3iwr9xalc-glibc-2.37-8.drv' failed with exit code 2;
       last 10 log lines:
       > make[2]: Entering directory '/build/glibc-2.37/localedata'
       > .././scripts/mkinstalldirs /nix/store/q7ms8ifk5cax2s1j0kzvd51sa3vdf5sl-glibc-2.37-8/lib/locale
       > mkdir -p -- /nix/store/q7ms8ifk5cax2s1j0kzvd51sa3vdf5sl-glibc-2.37-8/lib/locale
       > C.UTF-8...cannot map archive header: No such file or directory
       > make[2]: *** [Makefile:475: install-archive-C.UTF-8/UTF-8] Error 1
       > make[2]: Leaving directory '/build/glibc-2.37/localedata'
       > make[1]: *** [Makefile:736: localedata/install-locales] Error 2
       > make[1]: Leaving directory '/build/glibc-2.37'
       > make: *** [Makefile:9: localedata/install-locales] Error 2
       > /nix/store/cpy1x992qfbxamam5wvsbz2i8g5rdfp5-bootstrap-stage2-stdenv-linux/setup: line 140: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/ssj4hqswsajhrywqr76gy3j3iwr9xalc-glibc-2.37-8.drv'.
error: 1 dependencies of derivation '/nix/store/kxv209j18wn46ls7n6j48n1zz7pmb637-stdenv-linux.drv' failed to build
```

But actually, the error can be bypassed by removing (WTF???)

https://github.com/NixOS/nixpkgs/blob/826418fc35e4cd6e85a88edd389cb249a7aa9671/pkgs/development/libraries/glibc/default.nix#L99

And now it works!

```bash
$ result/bin/nix-build -A stdenv
/nix/store/w1gvbqp4y1d3yadzy6wsl3c93vxymmkb-stdenv-linux
```

```
$ result/bin/nix-build -A hello
/nix/store/9ys25fbiix1npb56q2dl85qjq1g0q8hz-hello-2.12.1

$ result/bin/hello
Bonjour, le monde !
```

Meanwhile, since the failure point being `mmap64()` in `locale/programs/locarchive.c`, I believe this is related to `binfmt` emulation.
