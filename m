From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: wrap in `pkgs.bash`
Date: Tue, 13 Jun 2023 18:10:56 +0000
Message-ID: <237601.c1589802203@nixpkgs.nixlore.dev>
In-Reply-To: <237601@nixpkgs.nixlore.dev>
References: <237601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237601#issuecomment-1589802203
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, this should work - but it does not.

```
❯ nix build github:srid/nixpkgs/patch-9#process-compose && cat result/bin/process-compose
#! /nix/store/f2fi9x1fnwly702yqdlsjhy46pcgz5vi-bash-5.2-p15/bin/bash -e
exec -a "$0" "/nix/store/vvvm0h959agfd8wiyk6ivnp7b1ynq1xn-process-compose-0.45.0/bin/.process-compose-wrapped"  "$@"
```
