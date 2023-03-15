From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Wed, 15 Mar 2023 19:04:33 +0000
Message-ID: <221361.rc1137617391@nixpkgs.nixlore.dev>
In-Reply-To: <221361.patch.f7d267b476bc@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev> <221361.patch.f7d267b476bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#discussion_r1137617391
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -270,6 +270,19 @@ let
>        outPath = builtins.path { inherit filter name; path = origSrc; };
>      };
>  
> +  predicateFilter = { name ? "source", src, predicate }:

I don't think this is a move in the right direction. By repeating each feature in the argument list, we're creating the square of the simpler api proposed in
 - https://github.com/NixOS/nixpkgs/pull/112083

I strongly suggest going with the two-argument `filter` and `setName` functions. They do not need extensibility because they have a single, well-defined responsibility. Any new responsibilities can be covered by new functions instead. Let's keep it simple.
