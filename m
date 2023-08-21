From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cava: add pipewire support
Date: Mon, 21 Aug 2023 15:09:11 +0000
Message-ID: <250025.c1686513936@nixpkgs.nixlore.dev>
In-Reply-To: <250025@nixpkgs.nixlore.dev>
References: <250025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250025#issuecomment-1686513936
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good! But you might want to make pipewire support optional with something like
> 
> ```nix
> {
>  # ...
>   , withPipewire ? true
> }: 
> ```
> 
> and
> 
> ```nix
> buildInputs = [ ] ++ lib.optionals withPipewire [ pipewire ];
> ```
> 
> Not everyone uses PW.

I don't think we need to gate this behind an argument. Not everyone uses pulse yet we build support for it here as well. I would typically reserve these enable arguments for when enable/disabling them has a fairly large impact, which I don't see here. The issue with arguments like these is that without reading the package source itself, you would have no idea they exist. For someone just doing `nix-shell -p cava` it's as a good as not having any support at all. They make sense when you expose two different top-level packages, ie cava-pulse and cava-pipewire. But this seems quite overkill in this case. That's just my own two cents, I will defer to what the package maintainers would like to do here.
