From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Wed, 18 Jan 2023 09:23:40 +0000
Message-ID: <209099.rc1073285637@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1068714681@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1068714681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1073285637
X-GitHub-Login: fricklerhandwerk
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

> it's nice to see the correspondence of the two instances.

> Currently the public functions of this library only depend on the internal functions. This is because generally the public functions have some extra error checking which isn't present in the internal ones. 

I find these rather weak arguments in themselves, but most importantly they miss my point.
Reusing the function obscures the purpose of the check, and reveals internals that are irrelevant at that point, and distracting. All we care about there is whether the path is valid, not how validity is determined (the error is null).

However internal a given piece of code may seem, it's still primarily for people to read, therefore these little things matter a lot. Every time someone has to complete your intended meaning in their head it's wasting (highly constrained) mental resources on something that is not "actually understanding what you're trying to achieve here".

I know that sounds really nitpicky, but I'm also convinced we've achieved the goal of highly maintainable code when someone as lazy and distracted as myself can read through the code linearly without much effort and still be sure to understand it completely. That may be a highly subjective and often unsuitable measure, but it's the closest to thing I have to imagine how uninitiated readers will deal with the code.
