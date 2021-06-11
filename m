From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 10:13:57 +0000
Message-ID: <113661.rc649861517@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.5a01a2019d00@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.5a01a2019d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649861517
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -200,6 +200,46 @@ rec {
>      let found = filter pred list;
>      in if found == [] then default else head found;
>  
> +  /* Takes a predicate and a list as input and
> +     returns a list of lists, separated by elements that match the predicate.
> +
> +     This is analoguous to `builtins.split separator string`,

Wonder if we should use a stronger name like `splitIf` or `splitListIf` to disambiguate from `builtins.split`?
