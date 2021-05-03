From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Recursive type deprecation
Date: Mon, 03 May 2021 20:17:10 +0000
Message-ID: <99132.rc625340926@nixpkgs.nixlore.dev>
In-Reply-To: <99132.rc506958092@nixpkgs.nixlore.dev>
References: <99132@nixpkgs.nixlore.dev> <99132.rc506958092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99132#discussion_r625340926
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -94,9 +94,12 @@ rec {
>      , # The deprecation message to display when this type is used by an option
>        # If null, the type isn't deprecated
>        deprecationMessage ? null
> +    , # The subtypes of this type. This is currently only used for being able to
> +      # issue deprecation warnings recursively
> +      subtypes ? {}

I opted for `nestedTypes`, which I think is easier to understand.
