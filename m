From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: split debuginfod into its own output
Date: Mon, 12 Jun 2023 09:07:24 +0000
Message-ID: <235618.c1586910287@nixpkgs.nixlore.dev>
In-Reply-To: <235618@nixpkgs.nixlore.dev>
References: <235618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235618#issuecomment-1586910287
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It makes a relatively big practical difference because it's the only thing making systemd depend on gcc.

`debuginfod` should not depend on full `gcc` clousure. If it does I think it's a bug and it should be fixed instead of elfutils.

Can you be a bit more specific here? Which `gcc` output you are concerned about? Some `gcc` outputs are used everywhere, like `libgcc` or `libstdc++`.

```
$ nix build github:NixOS/nixpkgs/staging-next#systemd
$ nix path-info -rsSh github:NixOS/nixpkgs/staging-next#systemd |& fgrep gcc
/nix/store/1hgk46w2n5fkw9n5b2z1wlx7swfahwg9-xgcc-12.3.0-libgcc                   139.1K  139.1K
/nix/store/d4wb4vw0i85xyy7qs82l4s4mr2yigvc9-gcc-12.3.0-libgcc                    139.1K  139.1K
/nix/store/75622q2wranjp6zl81ldq5j54s788dqz-gcc-12.3.0-lib                         7.5M   38.8M
```

These are not rare dependencies.
