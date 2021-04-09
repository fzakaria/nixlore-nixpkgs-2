From: "schneebyte" <schneebyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 09 Apr 2021 13:22:14 +0000
Message-ID: <112477.rc610621651@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc609699354@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc609699354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r610621651
X-GitHub-Login: schneebyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -1,34 +1,49 @@
> [...]
>    '';
>  
>    dontBuild = true;
>  
> -  installPhase = ''
> +  installPhase = attrs.installPhase or ''
> +    runHook preInstall
>      mix deps.get --only ${mixEnv}

That example was actually wrong, formatting messed it up.
I narrowed it down to the different length of the names of named captures?
But only with the sigil in elixir, not sure how to do it with :re.compile.

~r/(?\<xxx\>.)(?\<yyy\>.)/
Is fine because xxx and yyy are both length 3

But with
~r/(?\<xxxxx\>.)(?\<yy\>.)/
the beam file differs because xxxxx and yy have different lengths.

Weird stuff.
