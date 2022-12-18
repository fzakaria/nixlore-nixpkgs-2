From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: add apply and callWith
Date: Sun, 18 Dec 2022 00:05:40 +0000
Message-ID: <206619.rc1051500873@nixpkgs.nixlore.dev>
In-Reply-To: <206619.patch.8c3b2d503d57@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev> <206619.patch.8c3b2d503d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619#discussion_r1051500873
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -296,4 +296,32 @@ rec {
> [...]
>      in self;
>  
> +
> +
> +  /* Apply a function to an attrset or potential args, automatically filtering
> +     the set to those the function can accept.
> +     NOTE: This is strictly meant to be used with functions that accept attrsets
> +     as their argument, and is best suited for use with `setFunctionArgs'.

Then the name is too general.
I expected a function called `apply` to be like `merge = a: b: a // b;`, so `apply = f: a: f a`. Something you may use in folding function.
