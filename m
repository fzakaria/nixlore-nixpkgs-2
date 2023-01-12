From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Thu, 12 Jan 2023 08:42:50 +0000
Message-ID: <209304.c1379986136@nixpkgs.nixlore.dev>
In-Reply-To: <209304@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#issuecomment-1379986136
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> What about the older migrations?

see my PR

> From reading what you linked to, it sounds like you ran `ipfs daemon` with a repo, which required a migration.

yes

> The migration binary `fs-repo-11-to-12` was not in the `$PATH`, so Kubo downloaded it off the internet, which then failed to run.

i run

```sh
nix-shell -p ipfs kubo-migrator # aka: ipfs-migrator
which fs-repo-migrations
# /nix/store/af47hh83i6awalxhrfdpr40gks5cm0fi-kubo-migrator-2.0.2/bin/fs-repo-migrations
ipfs daemon
```

so ipfs should use `fs-repo-migrations`

it works with

```sh
nix-shell -p ipfs kubo-migrator-all-fs-repo-migrations
which fs-repo-11-to-12
# /nix/store/60fnfclibg8mn0f0s55yv6v07dz7vh4c-kubo-migrator-all-fs-repo-migrations-12.1.0.2/bin/fs-repo-11-to-12
ipfs daemon
```
