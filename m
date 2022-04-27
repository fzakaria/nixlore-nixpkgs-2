From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 18:39:53 +0000
Message-ID: <170550.c1111354071@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111354071
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah alright figured it out. After upgrading from 1.11.0 to 1.12.0 for some reason using the node installed by home-manager `/etc/profiles/per-user/dovalperin/bin/node` stopped working with prisma. Switching to explicitly requiring node in my flake.nix as per @pimeys demo. If this is intended behavior we should probably mention it somewhere since google currently indexes an [old answer](https://github.com/prisma/prisma/issues/3026#issuecomment-927258138) from @pimeys which does not include listing node explicitly in the flake when searching for "[prisma nixos](https://www.google.com/search?q=prisma+nixos&oq=prisma+nixos)".

Maybe we could ask the prisma folks to add a note in their docs pointing to https://github.com/pimeys/nix-prisma-example/
