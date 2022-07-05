From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: 2.2.4 -> 2.2.6
Date: Tue, 05 Jul 2022 17:38:48 +0000
Message-ID: <179949.c1175325500@nixpkgs.nixlore.dev>
In-Reply-To: <179949@nixpkgs.nixlore.dev>
References: <179949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179949#issuecomment-1175325500
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started nixpkgs-review on it which seems very long. However it quickly triggers two errors on linux-x86_64

```
error: builder for '/nix/store/9vdslflp9mbi6wxncvc9i08d7b5rn3x4-clpm-0.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > 71: (SB-IMPL::TOPLEVEL-INIT)
       > 72: ((FLET SB-UNIX::BODY :IN SB-IMPL::START-LISP))
       > 73: ((FLET "WITHOUT-INTERRUPTS-BODY-3" :IN SB-IMPL::START-LISP))
       > 74: (SB-IMPL::%START-LISP)
       >
       > unhandled condition in --disable-debugger mode, quitting
       > ;
       > ; compilation unit aborted
       > ;   caught 2 fatal ERROR conditions
       > ;   caught 18 WARNING conditions
       For full logs, run 'nix log /nix/store/9vdslflp9mbi6wxncvc9i08d7b5rn3x4-clpm-0.4.1.drv'.
error: builder for '/nix/store/qlax0myn7djpm2v3zbcsfaar7airkz1n-sbcl-2.0.8.drv' failed with exit code 1;
       last 10 log lines:
       > * make[1]: Leaving directory '/build/sbcl-2.0.8/contrib/sb-cover'
       > make: Leaving directory '/build/sbcl-2.0.8/contrib'
       >
       > WARNING! Some of the contrib modules did not build successfully or pass
       > their self-tests. Failed contribs:"
       >   sb-concurrency
       >
       > real      0m26.331s
       > user 0m22.647s
       > sys  0m3.565s
       For full logs, run 'nix log /nix/store/qlax0myn7djpm2v3zbcsfaar7airkz1n-sbcl-2.0.8.drv'.
```

Are these failures already expected or introduced by this change?
