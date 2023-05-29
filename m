From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 12:56:30 +0000
Message-ID: <234651.rc1209292382@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209292382
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -312,4 +319,68 @@ rec {
> [...]
> +
> +     The modifiers are a list of functions
> +     which the resulting derivation will pipe throug.
> +
> +     Type:
> +       extendRecursiveBuilder ::
> +         ((AttrSet -> AttrSet) -> Derivation)
> +         -> [ (Derivation -> Derivation) ]

It seems unnecessary to use a list here. All you could reasonably do is invoke them front to back or back to front. Which one of the two will happen is not clear. Instead, you could keep it simple and leave the function composition to the user. I wouldn't be surprised if this argument is a singleton list in most cases, which means that unnecessary list allocations and function calls need to happen, just to cancel out in the end.
