From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket FFI can't find external libraries
Date: Fri, 13 Oct 2023 09:17:20 +0000
Message-ID: <209660.c1761191971@nixpkgs.nixlore.dev>
In-Reply-To: <209660@nixpkgs.nixlore.dev>
References: <209660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209660#issuecomment-1761191971
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having issues with racket language server on macOS crashing because it was unable to find X11 libraries. Replacing `--enable-xonx` with `--enable-prefix` fixed it.

Here's the error message:
```
Process racket-langserver stderr finished
ffi-lib: could not load foreign library
  path: libX11.6.dylib
  system error: dlopen(libX11.6.dylib, 0x0006): tried: '/nix/store/wh9b3qchfz22ar7gjraza7fkj6nqxnw0-cairo-1.16.0/lib/libX11.6.dylib' (no such file), [snip]
```
