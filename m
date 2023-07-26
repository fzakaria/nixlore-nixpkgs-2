From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Wed, 26 Jul 2023 20:46:16 +0000
Message-ID: <245322.rc1275467815@nixpkgs.nixlore.dev>
In-Reply-To: <245322.rc1273286819@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.rc1273286819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1275467815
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

FWIW I think a `builtins` to do lexicographic comparison on *function-free* attrsets would be a great addition to Nix.  But it isn't there yet.
