From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Thu, 01 Jun 2023 16:32:01 +0000
Message-ID: <235267.rc1213411368@nixpkgs.nixlore.dev>
In-Reply-To: <235267.rc1212986842@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.rc1212986842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1213411368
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

Ugh, good catch! I added a test case for this.

I figured out how to make it work without much complication though, it's pretty fancy, check out the new commit!
