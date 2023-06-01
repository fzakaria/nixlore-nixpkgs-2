From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Thu, 01 Jun 2023 17:18:45 +0000
Message-ID: <235267.rc1213458370@nixpkgs.nixlore.dev>
In-Reply-To: <235267.rc1212986842@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.rc1212986842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1213458370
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

Yeah. Just wrote #8430, but the attrset allocations required to differentiate between returning and continuing make it seem quite expensive. And anything that avoids using `trampoline` would have to reimplement the idea as part of the caller's logic; no separation of concerns; an overly complicated function.

I think we can take the asymptotic hit for the best cases and optimize the constant factor of the case where the match could be anywhere. I think that's what this achieves now.
