From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Tue, 17 Jan 2023 18:00:43 +0000
Message-ID: <209099.rc1072589152@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1068714681@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1068714681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1072589152
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      => <error>
> +      subpath.join [ "../foo" ]
> +      => <error>
> +  */
> +  subpath.join = paths:
> +    assert assertMsg
> +      # Fast in case all paths are valid
> +      (all (path: subpathInvalidReason path == null) paths)

I like the `subpathInvalidReason` call a bit more over `isValid` because:
- `subpathInvalidReason` is used again later in this function, so we can't remove the dependency on it anyways, and it's nice to see the correspondence of the two instances.
- Currently the public functions of this library only depend on the internal functions. This is because generally the public functions have some extra error checking which isn't present in the internal ones. While `isValid` doesn't have any such error checking, it's still nice to maintain this property imo
