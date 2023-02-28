From: "busti" <busti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers: --cidfile flag breaks podman containers running in rootless mode.
Date: Tue, 28 Feb 2023 21:58:52 +0000
Message-ID: <207050.c1448979837@nixpkgs.nixlore.dev>
In-Reply-To: <207050@nixpkgs.nixlore.dev>
References: <207050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207050#issuecomment-1448979837
X-GitHub-Login: busti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ppenguin unfortunately, proper user services in nixos have been an open issue since 2017 https://github.com/NixOS/nixpkgs/issues/26128

Having proper user services without home manager would be nice though.  
Also since you mention cross-container networking, I personally believe that it would be much easier to simply start a podman compose script from a proper user service than trying to do everything from within nixos. Lot's of times I find that compose configs are provided by the maintainers of an open source project themselves and I personally do not want to have to convert that to some .nix expression.  

I have personally switched to doing that from within a home-manager config which I now have as a part of my server config.  

There also is https://github.com/hercules-ci/arion but I don't believe it is worth it to convert all the random `docker-compose.yml` files I come across to `.nix` only to have them change in the future.
