From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Wed, 20 Sep 2023 21:12:25 +0000
Message-ID: <255025.rc1332191772@nixpkgs.nixlore.dev>
In-Reply-To: <255025.rc1332145871@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev> <255025.rc1332145871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025#discussion_r1332191772
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -105,27 +154,131 @@ The only way to change which files get added to the store is by changing the `fi
> [...]
> +    let
> +      # Annotate the elements with context, used by _coerceMany for better errors
> +      annotated = imap0 (i: el: {
> +        context = "element ${toString i}";
> +        value = el;
> +      }) arg;
> +
> +      filesets = _coerceMany "lib.fileset.unions" annotated;

I can never remember the order of `pipe`, probably because I dislike it.
Whatever works, I guess.
