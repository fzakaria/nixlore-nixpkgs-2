From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: auto-generate asserts and attrset library docs
Date: Thu, 08 Dec 2022 19:32:40 +0000
Message-ID: <126213.rc1043744974@nixpkgs.nixlore.dev>
In-Reply-To: <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
References: <126213@nixpkgs.nixlore.dev> <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126213#discussion_r1043744974
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -199,16 +231,27 @@ rec {
> [...]
> +    set: map (x: set.${x}) nameList;
>  
>  
>    /* Return the values of all attributes in the given set, sorted by
>       attribute name.
>  
> +     Provides a backwards-compatible interface of `builtins.attrValues` for Nix version older than 1.8.
> +

We don't need to include this in the docs, if anything the compatibility code can be removed since 1.8 is already way older than `lib/minver.nix`
```suggestion
```
