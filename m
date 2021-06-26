From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Sat, 26 Jun 2021 18:14:43 +0000
Message-ID: <95903.c869041761@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-869041761
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @domenkozar I only recently began experimenting with Nix. I have an M1 available which I can test on, but I'm not sure how. Instructions on how to install & test, if you're willing and have the time to write them, would be great
> 
> If you follow the standard installation instructions, you can then create and/or edit `/etc/nix/nix.conf` to have the following:
> 
> ```
> system = x86_64-darwin
> # system = aarch64-darwin
> extra-platforms = x86_64-darwin aarch64-darwin
> ```
> 
> Switching between the two systems is just commenting out one and uncommenting the other, then running:
> 
> ```
> nix-env -iA nixpkgs.nix
> ```
> 
> I'm currently running `x86_64-darwin` since large swaths of the software I need to use doesn't build on M1, but switching is quick and easy. :)

It should be the other way around, using `aarch64-darwin` as system so that by default things are native. Then, fallback to rosetta for things that don't work.
