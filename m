From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Tue, 13 Sep 2022 10:23:37 +0000
Message-ID: <188301.rc969440931@nixpkgs.nixlore.dev>
In-Reply-To: <188301.patch.dbbfab8382fe@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev> <188301.patch.dbbfab8382fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#discussion_r969440931
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -229,6 +229,42 @@ let
> [...]
> +      filterFiles ./. (lib.hasSuffix ".html")
> +  */
> +  filterFiles = src: filter:
> +    let
> +      includedPaths =
> +        builtins.filter
> +          filter
> +          (lib.filesystem.listFilesRecursive src);

This does not actually support all `sourceLike` values, such as the result of `cleanSource`. Types are a bit vague in Nix documentation, so I really can't blame you for not picking up on this subtlety.
