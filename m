From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tailscale: 1.46.1 -> 1.48.1
Date: Wed, 23 Aug 2023 01:11:06 +0000
Message-ID: <250648.c1689117748@nixpkgs.nixlore.dev>
In-Reply-To: <250648@nixpkgs.nixlore.dev>
References: <250648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250648#issuecomment-1689117748
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very nice. Welcome aboard @mfrw
> 
> One nitpick is we typically swap out the go version within `all-packages.nix`
> 
> I believe the benefit of doing this is it's easier to see all the packages not using default `buildGoModule` in one place when updating but I don't have much of a preference myself
> 
> so the bit like this `tailscale = callPackage ../xyz { };` would become something like this
> 
> ```
> tailscale = callPackage ../xyz {
>   buildGoModule = buildGo121Module;
> };
> ```
> 
> (close approximations)

Thanks, this looks like a much cleaner approach :)
