From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: set LEAN_CC to stdenv cc
Date: Sun, 19 Dec 2021 16:14:55 +0000
Message-ID: <151328.c997418883@nixpkgs.nixlore.dev>
In-Reply-To: <151328@nixpkgs.nixlore.dev>
References: <151328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151328#issuecomment-997418883
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, build fails for me with:
```
error: invalid format string: expected `'}'`, found `'/'`
  --> src/elan-dist/src/component/package.rs:80:21
   |
80 | LEAN_CC="${LEAN_CC:-/nix/store/xiq6j4jsyj351p8q3yw9cg1hdqp9m685-gcc-wrapper-10.3.0/bin/cc}" exec -a "$0" {} "$@" -L {}/lib  # use bundled...
   |           -         ^ expected `}` in format string
   |           |
   |           because of this opening brace
   |
   = note: if you intended to print `{`, you can escape it using `{{`

error: could not compile `elan-dist` due to previous error
error: builder for '/nix/store/6bqgx9drf711r443ghbb51p3hqn2ds0d-elan-1.3.1.drv' failed with exit code 101;
```
