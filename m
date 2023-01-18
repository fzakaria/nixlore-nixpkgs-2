From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.path.append: init
Date: Wed, 18 Jan 2023 14:43:47 +0000
Message-ID: <208887.rc1073628721@nixpkgs.nixlore.dev>
In-Reply-To: <208887.rc1069206844@nixpkgs.nixlore.dev>
References: <208887@nixpkgs.nixlore.dev> <208887.rc1069206844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208887#discussion_r1073628721
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -94,6 +95,47 @@ let
> [...]
> +      append /foo "../bar"
> +      => <error>
> +  */
> +  append = base: subpath:
> +    assert assertMsg (isPath base)
> +      "lib.path.append: The first argument is of type ${builtins.typeOf base}, but a path value was expected";
> +    assert assertMsg (subpathInvalidReason subpath == null)
> +      "lib.path.append: Second argument is not a valid subpath string: ${subpathInvalidReason subpath}";

In terms of consistency, we can of course fix up the code in multiple places at once in a follow-up. I'd just prefer to start while creating new code instead of piling up more work for later, which is more probable to get glanced over.
