From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Wed, 11 Jan 2023 18:44:16 +0000
Message-ID: <209304.c1379331861@nixpkgs.nixlore.dev>
In-Reply-To: <209304@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#issuecomment-1379331861
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Replace them with a stub as discussed in [#168480 (comment)](https://github.com/NixOS/nixpkgs/pull/168480#issuecomment-1118398642), so that `fs-repo-migrations` still finds the binaries in the PATH and never attempts to download these binaries from the internet, because that is a bit uncool.

this fails because [ld-linux.so is missing](https://github.com/ipfs/kubo/issues/2907#issuecomment-1378801936)

> If anyone still wants to actually use these migrations, they should use an old version of Nixpkgs that still includes Go 1.16.

not practical, as this will compile go_1_16 = slow

the fix is as simple as https://github.com/ipfs/fs-repo-migrations/pull/163
