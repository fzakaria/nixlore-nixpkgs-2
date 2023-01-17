From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Tue, 17 Jan 2023 20:35:29 +0000
Message-ID: <188301.rc1072780459@nixpkgs.nixlore.dev>
In-Reply-To: <188301.rc969448408@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev> <188301.rc969448408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#discussion_r1072780459
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -229,6 +229,42 @@ let
> [...]
> +    let
> +      includedPaths =
> +        builtins.filter
> +          filter
> +          (lib.filesystem.listFilesRecursive src);
> +
> +      name =
> +        # Fix the problem of store paths names causing a rebuild every time they change.

Actually this is no good, because it reintroduces the parent path impurity.
Unfortunately it's up to us to make sure that the evaluation of a directory does not depend on the location of that directory. That location includes the basename: someone may use a different checkout, or a flake source may resolve to a different location depending on the *entire* project through the store path hash, thereby largely defeating the purpose of source filtering.
`name` should be `"source"` unless the caller specifies something else. In this case you can let the caller set the name afterwards with `cleanSourceWith`. @infinisil is working on https://github.com/NixOS/nixpkgs/pull/112083, which will add a more convenient function for setting the name.
