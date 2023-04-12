From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: deunify clang/gcc handling of `-B` flag
Date: Wed, 12 Apr 2023 08:03:41 +0000
Message-ID: <225846.c1504839921@nixpkgs.nixlore.dev>
In-Reply-To: <225846@nixpkgs.nixlore.dev>
References: <225846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225846#issuecomment-1504839921
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's unfortunate. I think `nixpkgs` uses `-Blib/gcc/${target}/${version}` only to redirect the lookup of `crt*.o` files. `include/` change was unexpected. The rest is handled by `-I/-isystem/-idirafter` and `-L` flags.

Longer term we might need to avoid aliasing `*.o / include` by storing them in different directories. Or by tweaking `gcc` not to use `-isystem` injection for this case. Or by changing the order of how `cc-wrapper` injects `-I/-isystem/-idirafter` to play nicer with `-B` option (rare external firmware packages likely use it as well).
