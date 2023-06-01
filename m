From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Thu, 01 Jun 2023 17:07:39 +0000
Message-ID: <235267.rc1213447734@nixpkgs.nixlore.dev>
In-Reply-To: <235267.rc1212986842@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.rc1212986842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1213447734
X-GitHub-Login: infinisil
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

Yeah, though iteration should be really fast still, since it will have to evaluate barely anything for every iteration after the match.
