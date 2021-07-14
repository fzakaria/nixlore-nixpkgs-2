From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plausible: Fix shell scripting errors, runtime fixes
Date: Wed, 14 Jul 2021 17:18:32 +0000
Message-ID: <130062.c880070156@nixpkgs.nixlore.dev>
In-Reply-To: <130062@nixpkgs.nixlore.dev>
References: <130062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130062#issuecomment-880070156
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have to admit that I somehow lost track of what your issues are specifically after reading something in multiple threads/conversations. Are the fixes here plus #130101 sufficient?

@Ma27 Yes. Concretely, there were 3 issues I encountered in this order:

1. Clickhouse is not available on cache.nixos.org (#130101).
2. Our shell scripts not erroring on failure, making it hard to debug why things aren't working (fixed by https://github.com/NixOS/nixpkgs/pull/130062/commits/8613698df0674935d4b9c385e2c1a41b64447985 in this PR)
3. `migrate.sh` failing to set up the clickhouse schema for plausible. Because the nixpkgs patch bumped the `ecto_sql` dependency to 3.6, which resulted in a call to function `lock_for_migrations`. But this function does not exist in the `clickhouse_ecto` version pinned by `plausible-1.3.0`. Thus, `migrate.sh` crashes with `ClickhouseEcto.lock_for_migrations/3 is undefined or private`. (Fixed by https://github.com/NixOS/nixpkgs/pull/130062/commits/6de23b983d2659d1a4782db4ea582bdfb52eb5b5 in this PR)
lock_for_migrations
> I mean, the `createdb.sh` somehow succeeded still.

I made a mistake in the commit message: It is `migrate.sh` that does the nonexistent function call, not `createdb.sh`. I've just force-pushed to fix the commit message.

I believe it should be impossible to deploy a working Plausible service on `6de23b983d2659d1a4782db4ea582bdfb52eb5b5^` (the commit before my fix), or on `nixos-unstable`, with the Plausible version packaged there.

Because that function that's called there, `lock_for_migrations`, does not exist, so Elixir crashes.

I have verified that using:

```
cd /nix/store/a9scafm69xld0hnl3vhvzrqb08zbfhk8-plausible-1.3.0/lib/clickhouse_ecto-0.2.8/ebin/
iex
import Elixir.ClickhouseEcto
exports Elixir.ClickhouseEcto
```

This prints the functions in the module, and `lock_for_migrations/3` is not among them in `nixos-unstable`.

If you run the NixOS tests on current `nixos-unstable`, it does indeed show the failing function call:

```sh
NIX_PATH=nixpkgs=. nix-build --no-link nixos/tests/plausible.nix
```

Output:

```
machine # [   29.129497] dmqx3vgkg844pjdvgw0adx41lckzip01-plausible-setup[1086]: ** (UndefinedFunctionError) function ClickhouseEcto.lock_for_migrations/3 is undefined or private
```

So the conclusion here is that because of the lack of effective `set -e` the nixpkgs pre-start scripts, they just continued even though `migrate.sh` failed, and the checks that the NixOS VM test currently does work anyway, even though the Clickhouse DB is not properly migrated.

> I'd really like to fully understand what went wrong there :D

Yes, full understanding is usually the best approach. :+1: 

Hope the above helps clear it up!
