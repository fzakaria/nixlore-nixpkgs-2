From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: add @swc in separate directory
Date: Wed, 17 Feb 2021 08:38:01 +0000
Message-ID: <113294.c780395999@nixpkgs.nixlore.dev>
In-Reply-To: <113294@nixpkgs.nixlore.dev>
References: <113294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113294#issuecomment-780395999
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 When you talk about evaluation memory, are you talking about build jobs on hydra for example that need to build the whole set of packages?

To bring more information around the discussion of the cache.
The problem we are discussing here is that many requests need to be made to npm. Those requests are the thing that take time. node2nix (as I understand from checking the logs when running it) does have a cache, i.e. subsequent requests for the same package will be very fast. However our problem here lies in the sheer amount of different packages that need to be requested. It seems that between 2 runs, some requests need to be made again. I would say that it looks like there is a time parameter for the cache (i.e. if a request is more than 5 min old, remake it).
