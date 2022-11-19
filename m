From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binary cache not reachable, but grub is still updated
Date: Sat, 19 Nov 2022 12:12:27 +0000
Message-ID: <100995.c1320872451@nixpkgs.nixlore.dev>
In-Reply-To: <100995@nixpkgs.nixlore.dev>
References: <100995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100995#issuecomment-1320872451
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is/was a `nixos-rebuild` bug.  

Nix tried to fetch the expressions to be evaluated because it thought its cache was out of date, couldn't and then continued with the old cached expressions. Those successfully evaluated to a nixos generation that had already been built before, so nothing had to be built or printed.  
`nixos-rebuild` then activated the generation Nix successfully built which resulted in GRUB being installed, as always when a generation with GRUB enabled is activated. This is expected behaviour.

The second rebuild simply failed because you weren't able to fetch a source to produce a required output path.
