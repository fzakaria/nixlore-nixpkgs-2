From: "levex" <levex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.31.1 -> 1.32.3
Date: Wed, 12 Apr 2023 15:26:17 +0000
Message-ID: <221462.c1505473062@nixpkgs.nixlore.dev>
In-Reply-To: <221462@nixpkgs.nixlore.dev>
References: <221462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221462#issuecomment-1505473062
X-GitHub-Login: levex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's a build failure
```
on c1a01a3ddafe8f5a070ada2abaf44757912cdeda
$ nix-build -E 'with import <nixpkgs> {}; callPackage pkgs/development/web/deno/default.nix {}'
[...snip...]
error: builder for '/nix/store/msc0bjzhjqxn2w887j6ryjgk7263a4hc-deno-1.32.3.drv' failed with exit code 101;
       last 10 log lines:
       >   --> ext/http/lib.rs:61:5
       >    |
       > 61 | use std::pin::pin;
       >    |     ^^^^^^^^^^^^^
       >    |
       >    = note: see issue #93178 <https://github.com/rust-lang/rust/issues/93178> for more information
       >
       > For more information about this error, try `rustc --explain E0658`.
       > error: could not compile `deno_http` due to 3 previous errors
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/msc0bjzhjqxn2w887j6ryjgk7263a4hc-deno-1.32.3.drv'.
```
aarch64-darwin M2 macbook pro
