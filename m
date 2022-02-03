From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-interactive: drop in favor of enabling readline support by default
Date: Thu, 03 Feb 2022 16:40:16 +0000
Message-ID: <157506.c1029179199@nixpkgs.nixlore.dev>
In-Reply-To: <157506@nixpkgs.nixlore.dev>
References: <157506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157506#issuecomment-1029179199
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This means making everything that depends on sqlite also depend on readline (and ncurses). Since sqlite is such a central dependency, I'm not really in favor of that. It may be okay if only the `bin` output depends on readline.

`bin` and `dev` has references, `out` does not:
```
[nix-shell:~/.cache/nixpkgs-review/pr-157506-2]$ nix-build ./nixpkgs/ -A sqlite.all
/nix/store/vibd2aw0anf9f27lfld283zarj2zs220-sqlite-3.37.2-bin
/nix/store/jiwyvk58gqwbj5p0039jzk81vwxpjgh8-sqlite-3.37.2-dev
/nix/store/h4dbl34i1zzv85dv9qsk54813wbfg094-sqlite-3.37.2
/nix/store/sgj5azz9kygzf7ka08b4466d19maswz0-sqlite-3.37.2-debug

[nix-shell:~/.cache/nixpkgs-review/pr-157506-2]$ nix-store -q --requisites /nix/store/vibd2aw0anf9f27lfld283zarj2zs220-sqlite-3.37.2-bin | grep -E '(ncurses|readline)'
/nix/store/iy7imrpc2flschksclab3qg5dnwpjqj8-ncurses-6.3
/nix/store/f3b9c78nyhc322kp3b3pj7g3zcfkc0zf-readline-6.3p08

[nix-shell:~/.cache/nixpkgs-review/pr-157506-2]$ nix-store -q --requisites /nix/store/jiwyvk58gqwbj5p0039jzk81vwxpjgh8-sqlite-3.37.2-dev | grep -E '(ncurses|readline)'
/nix/store/iy7imrpc2flschksclab3qg5dnwpjqj8-ncurses-6.3
/nix/store/f3b9c78nyhc322kp3b3pj7g3zcfkc0zf-readline-6.3p08

[nix-shell:~/.cache/nixpkgs-review/pr-157506-2]$ nix-store -q --requisites /nix/store/h4dbl34i1zzv85dv9qsk54813wbfg094-sqlite-3.37.2 | grep -E '(ncurses|readline)'
```
