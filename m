From: "jgarte" <jgarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkhttpd service: chroot option
Date: Fri, 15 Jan 2021 22:25:42 +0000
Message-ID: <103991.c761229996@nixpkgs.nixlore.dev>
In-Reply-To: <103991@nixpkgs.nixlore.dev>
References: <103991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103991#issuecomment-761229996
X-GitHub-Login: jgarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peterhoeg is the module author I believe.

@aanderse Thanks for catching that. I confused the package maintainer with the service module author.

> You need to add [`CAP_SYS_CHROOT`](https://linux.die.net/man/2/chroot) to `AmbientCapabilities`, conditional on the chroot option being set of course.

Thanks! I found two extant examples of `AmbientCapabilities` and `CAP_SYS_CHROOT` being set in nixpkgs in case anyone would like to take a look. Below are the links for convenience:

1. [unbound service](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/unbound.nix#L180)

1. [icecream service](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/icecream/daemon.nix#L148)

I'd be happy to make a pull request with the additions for code review after @peterhoeg advises.
