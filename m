From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Woodpecker CI does not work correctly out of the box
Date: Fri, 18 Aug 2023 07:29:29 +0000
Message-ID: <249602.c1683486845@nixpkgs.nixlore.dev>
In-Reply-To: <249602@nixpkgs.nixlore.dev>
References: <249602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249602#issuecomment-1683486845
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes and for nix, nix should take care of that on its own ... as the pre build binary's might not work here ?

Yes, [e.g. like this](https://github.com/lounge-rocks/the-lounge/blob/89f73ae27fa4141eb5bf7b5de1df7fdcd27ac7f6/modules/woodpecker/local-agent.nix#L61-L62)

Since there also is a [NixOS module](https://github.com/NixOS/nixpkgs/blob/b30c68669df77d981ce4aefd6b9d378563f6fc4e/nixos/modules/services/continuous-integration/woodpecker/agents.nix) it might make sense to enable it there. @ambroisie you seem to be maintainer of it, would you consider it useful to add it there? There might be other parts worth porting, e.g. the bindpaths required to allow nix to run in the local backend.

> Indeed, this should be using `local` instead of `exec`, this was a typo in the docs.

Should be fixed in the [example of the module](https://github.com/NixOS/nixpkgs/blob/466a8156831a39e86993c852d280c7b1a7242d29/nixos/modules/services/continuous-integration/woodpecker/agents.nix#L122-L126)
