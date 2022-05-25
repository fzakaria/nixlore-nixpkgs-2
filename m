From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Wed, 25 May 2022 18:42:58 +0000
Message-ID: <150771.rc881996752@nixpkgs.nixlore.dev>
In-Reply-To: <150771.rc775030038@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.rc775030038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r881996752
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -123,6 +123,55 @@ rec {
> [...]
> +
> +      singleAtom = nullOr (oneOf [
> +        bool
> +        int
> +        float
> +        str
> +      ]) // {
> +        description = "atom (null, bool, int, float or string)";



> > add path?
> 
> maybe? we should check why it wasn't added to other formats

Perhaps because explicit is good. Implicit string coercions can be considered a mistake.

> Should I modify both?

Feel free.



> > make this type overridable as a parameter?
> 
> how would the conversion to string work?

Provided in the type, like `coercedTo` does, perhaps. We can scope this out.



> > make this type reusable elsewhere?
> 
> This is slightly different from others because it only allows top-level definitions

:+1:
