From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Tue, 01 Mar 2022 09:55:29 +0000
Message-ID: <156533.rc816614848@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc816341556@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc816341556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r816614848
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -608,7 +608,11 @@ rec {
> [...]
>                else throw "A submoduleWith option is declared multiple times with the same specialArgs \"${toString (attrNames intersecting)}\"";
>              shorthandOnlyDefinesConfig =
> -              if lhs.shorthandOnlyDefinesConfig == rhs.shorthandOnlyDefinesConfig
> +              if lhs.shorthandOnlyDefinesConfig == null
> +              then rhs.shorthandOnlyDefinesConfig
> +              else if rhs.shorthandOnlyDefinesConfig == null
> +              then lhs.shorthandOnlyDefinesConfig
> +              else if lhs.shorthandOnlyDefinesConfig == rhs.shorthandOnlyDefinesConfig

> Since `null` is now an allowed value

I disagree. You'd have to read the implementation to find that null is acceptable in some situations.

To keep things simple and, I've decided to default it to `true`. I don't see much point in documenting this though.
