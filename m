From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: prefer extracting data locally
Date: Sun, 24 Apr 2022 16:18:11 +0000
Message-ID: <170081.c1107872380@nixpkgs.nixlore.dev>
In-Reply-To: <170081@nixpkgs.nixlore.dev>
References: <170081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170081#issuecomment-1107872380
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm connecting to a store through [`nix-serve`](https://github.com/edolstra/nix-serve), which doesn't compress packages before serving them. So for me, downloading the 1.2GB tarball and then extracting it will take less time than downloading 2GB uncompressed. Perhaps this is more of an issue with nix-serve.

Not sure, nix-serve doesn't do anything but serve an existing nix store which is a mostly similar but still slightly different usecase than a classic binary cache. It would be interesting to see if compression at the transport level could help with this usecase.

> Do you know the compressed size of the data package, for comparison? If it's less than or equal to the original tarball then I would say this PR isn't necessary.

It's 1.1 GB in my cachix.

> > the speed to the cache I use is larger than the speed to wildfiregames' servers.
> 
> The source tarball is usually cached too, so you can still get the benefit of the faster connection to the cache if this is applied.

Not the case for me. I only push the built closure to my cache to save on space.

> > Decompression of cached packages also feels quicker because they can be extracted while being downloaded.
> 
> Since the data package isn't available on [cache.nixos.org](https://cache.nixos.org/), anyone who is only using the default cache will already have the experience of downloading the data (directly from wildfiregames) and unpacking it.

True, but this PR will have no effect for those users anyway.
