From: "lillycham" <lillycham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket FFI can't find external libraries
Date: Wed, 08 Feb 2023 18:30:40 +0000
Message-ID: <209660.c1423064420@nixpkgs.nixlore.dev>
In-Reply-To: <209660@nixpkgs.nixlore.dev>
References: <209660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209660#issuecomment-1423064420
X-GitHub-Login: lillycham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also seems to cause DrRacket to be unusable on Darwin -
```
ffi-lib: could not load foreign library
  path: libX11.6.dylib
  system error: dlopen(libX11.6.dylib, 0x0006): tried: '/nix/store/bp8rmv0frh0xqlkkbh8nfydln2q4j7yn-cairo-1.16.0/lib/libX11.6.dylib' (no such file), [...]
  context...:
   /nix/store/p0n37azblcw6n7mqnr3cxlfdynagpwgp-racket-8.7/share/racket/collects/ffi/unsafe.rkt:131:0: get-ffi-lib
   body of "/nix/store/p0n37azblcw6n7mqnr3cxlfdynagpwgp-racket-8.7/share/racket/pkgs/gui-lib/mred/private/wx/gtk/x11.rkt"
   body of "/nix/store/p0n37azblcw6n7mqnr3cxlfdynagpwgp-racket-8.7/share/racket/pkgs/gui-lib/mred/private/wx/platform.rkt"
```
I assume this is also connected with an unrelated issue though - don't think racket GUI is supposed to use X11 on macOS?
