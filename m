From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 13:47:38 +0000
Message-ID: <170550.c1111025834@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111025834
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have historically used the system prisma but tried the node_modules one as per @superherointj suggestion.
> ## Relevant info
> 
> `which prisma`: `/nix/store/jil7aq79s5s3k3hxijjd2mygigv8yzdn-prisma-3.12.0/bin/prisma`
> 
> `prisma generate`:
> 
> ```
> Environment variables loaded from .env
> Prisma schema loaded from prisma/schema.prisma
> Warning Precompiled binaries are not available for nixos.
> Warning Precompiled binaries are not available for nixos.
> 
> ✔ Generated Prisma Client (3.12.0 | library) to ./node_modules/@prisma/client in 144ms
> You can now start using Prisma Client in your code. Reference: https://pris.ly/d/client
> 
> import { PrismaClient } from '@prisma/client'
> const prisma = new PrismaClient()
> ```
> 
> Running my application:
> 
> ```
> throw new PrismaClientInitializationError(`Unable to load Node-API Library from ${import_chalk4.default.dim(this.libQueryEnginePath)}, Library may be corrupt`, this.config.clientVersion);
> Error: Unable to load Node-API Library from /nix/store/gvv3vbqx7sxb3va391bh8ps2p20axkc6-prisma-engines-3.12.0/lib/libquery_engine.node, Library may be corrupt
> ```

As you had a version mismatch problem first.
Please confirm that *after* you fixed the version problem:

1) deleted package-lock.json
2) *deleted node_modules folder*
3) npm config set save-exact=true
4) npm install

(Feel free to do it again.)
