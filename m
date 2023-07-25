From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 25 Jul 2023 10:38:25 +0000
Message-ID: <245322.rc1273344418@nixpkgs.nixlore.dev>
In-Reply-To: <245322.rc1273286819@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.rc1273286819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1273344418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -453,4 +507,16 @@ let
> [...]
>    };
>  
> +  # Given a list of values which do not contain functions, return
> +  # another list with duplicates removed, in undefined but
> +  # deterministic order.
> +  #
> +  # TODO: possibly move into /lib/
> +  internStringifiable = list:

> If this function can easily be expressed using existing `lib` functions

Using `lib.unique` to remove the duplicates from a list is O(n^2).

> Maybe see also #239722

That function is O(n log n), but it merely returns a boolean indicating if all the elements are unique, rather than removing the duplicates.  More importantly, it expects a comparison function.  In this case the needed function would be a lexicographic comparison function on attrsets, which I don't believe exists in `lib`.  Are you asking me to write one?
