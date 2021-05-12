From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Wed, 12 May 2021 20:15:27 +0000
Message-ID: <121490.rc631367561@nixpkgs.nixlore.dev>
In-Reply-To: <121490.rc624729319@nixpkgs.nixlore.dev>
References: <121490@nixpkgs.nixlore.dev> <121490.rc624729319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490#discussion_r631367561
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -3,19 +3,19 @@
> [...]
> -     Intended to be used to augment asserts with helpful error messages.
> +    Intended to be used to augment asserts with helpful error messages.
>  
> -     Example:
> -       assertMsg false "nope"
> -       => false
> -       stderr> trace: nope
> +    Example:

> > I like the general idea of doing this.
> > However, there are some things I don't like about the current formatting:
> > 
> > * I don't think comments should be reformatted; they sometimes contain nix expressions, which are now flattened by the formatter (or it should be more intelligent, but I think not formatting is better)
> > * I saw something where multiple values were listed like below, and the formatting got weird
> > 
> > packageA,
> > # comment
> > packageB,
> > # comment
> > It was formatted to this:
> > packageA
> > , # comment
> > packageB
> > , # comment
> > The comments are really not great, the second thing is less of an issue, but I'd never manually format it like that.
> > (This was just with a brief look, haven't looked very long at this)
> 
> That looks like [nix-community/nixpkgs-fmt#243](https://github.com/nix-community/nixpkgs-fmt/issues/243)

That's fixed in nixpkgs-fmt master. Going to see if I can use that version and test it here.
