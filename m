From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.warn: Add NIX_ABORT_ON_WARN for call traces
Date: Wed, 06 Oct 2021 22:26:17 +0000
Message-ID: <140763.rc723719017@nixpkgs.nixlore.dev>
In-Reply-To: <140763.rc723688379@nixpkgs.nixlore.dev>
References: <140763@nixpkgs.nixlore.dev> <140763.rc723688379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140763#discussion_r723719017
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -303,7 +303,25 @@ rec {
>    # TODO: figure out a clever way to integrate location information from
>    # something like __unsafeGetAttrPos.
>  
> -  warn = msg: builtins.trace "[1;31mwarning: ${msg}[0m";
> +  /*
> +    Print a warning before returning the second argument. This function behaves
> +    like `builtins.trace`.

I've clarified it, but left out the color, because we may want to change that to match Nix, which is switching to purple last time I checked.
