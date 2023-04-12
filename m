From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Wed, 12 Apr 2023 18:10:07 +0000
Message-ID: <210423.rc1164481429@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1164135395@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1164135395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1164481429
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +174,104 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      let
> +        path2Deconstructed = deconstructPath path2;
> +      in
> +        assert assertMsg
> +        (path1Deconstructed.root == path2Deconstructed.root) ''
> +          lib.path.hasPrefix: Filesystem roots must be the same for both paths, but paths with different roots were given:
> +              first argument: "${toString path1}" (root "${toString path1Deconstructed.root}")
> +              second argument: "${toString path2}" (root "${toString path2Deconstructed.root}")'';

Alright then I guess. ViewPatterns would be nice.

I fell into this rabbit hole by the way, while unaware of the uncached transformation https://github.com/NixOS/nix/issues/8211

It stops just short of ViewPatterns, unless `@=` isn't deduplicated or has a non-deduped variant (though I guess at that point we need keywords instead of operator soup).
