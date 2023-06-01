From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Thu, 01 Jun 2023 16:51:17 +0000
Message-ID: <235267.rc1213431666@nixpkgs.nixlore.dev>
In-Reply-To: <235267.rc1212986842@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.rc1212986842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1213431666
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -198,8 +198,20 @@ rec {
> [...]
> +        if index >= len then
> +          default
> +        else if pred value then
> +          value
> +        else
> +          recurse (index + 1);
> +    in
> +    recurse 0;

Ah, `foldl'`. That does iterate, but always a fixed number of times. That makes the solution O(length), so no early cutoff. That could make repeated lookups into the front of a large list significantly slower, but it is already a big improvement over `filter`.
