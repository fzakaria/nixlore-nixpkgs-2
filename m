From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: add mkAllocModule
Date: Thu, 21 Sep 2023 15:07:36 +0000
Message-ID: <248736.rc1333223587@nixpkgs.nixlore.dev>
In-Reply-To: <248736.patch.f159f9b0e8ef@nixpkgs.nixlore.dev>
References: <248736@nixpkgs.nixlore.dev> <248736.patch.f159f9b0e8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248736#discussion_r1333223587
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -187,6 +189,218 @@ rec {
> [...]
> +    internal ? null,
> +    # `relatedPackages` parameter passed to the outer mkOption
> +    relatedPackages ? null,
> +    # `visible` parameter passed to the outer mkOption
> +    visible ? null,
> +    # `description` parameter passed to the outer mkOption
> +    description ? null,
> +    #

This is a lot of duplication. Couldn't the allocator be returned as a type instead?
Instead of `apply`, you could post-compose to the `merge` function.
