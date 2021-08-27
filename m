From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Fri, 27 Aug 2021 20:02:36 +0000
Message-ID: <133984.c907445249@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-907445249
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Fix `redis`' `unixSocketPerm` default to `660` instead of the old `750` which is unusable to the group.
- [X] Fix `redis` integration now that there is a `redis-server` per service.
- [X] Removed `sshrht` user, `srht-dispatch` is back to being run as `root`, handling everything including supplementary groups with a patch proposed upstream.
- [X] Removed remnants of the failed attempt to use Celery queues.
- [X] Fix `srht-keys`, `gitsrht-keys` and `gitsrht-update-hook` to be able to connect to `redis` through a Unix socket. Those patches have been [proposed to upstream](https://lists.sr.ht/~sircmpwn/sr.ht-dev/%3C20210823170053.1485245-1-julm%2Bsrht%40sourcephile.fr%3E#%3C20210827194253.79532-1-julm+srht@sourcephile.fr%3E)

Note that testing the Go patches using Nixpkgs proved to be more difficult than I expected: there is no composable override like `haskellPackages.extend`'s and not even a local override like `python.packageOverrides`. Indeed, Nixpkgs' `buildGoModule` uses a fixed-output derivation handing-over the managing of dependencies to Go. Studying `buildGoModule` and being comfortable with `go mod` were needed to find a way for patching a Go dependency (`srht-keys`) and using this patched version in another Go dependency (`gitsrht-keys`).
People interested in this hack can review `overrideModAttrs` in:
https://github.com/NixOS/nixpkgs/pull/133984/commits/1895df927100a7efdaf615f893d3bf936bff0bf2#diff-8074eef55d9844e98e449c5b3c5a424bd457bd2c3235a2fddba99356e1c6adf2R46-R66
