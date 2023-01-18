From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Wed, 18 Jan 2023 19:08:10 +0000
Message-ID: <209375.rc1073962645@nixpkgs.nixlore.dev>
In-Reply-To: <209375.rc1069219632@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.rc1069219632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1073962645
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
>      # An empty string is not a valid relative path, so we need to return a `.` when we have no components
>      (if components == [] then "." else concatStringsSep "/" components);
>  
> +
> +  # Takes a Nix path value and deconstructs it into the filesystem root
> +  # (generally `/`) and a subpath
> +  deconstructPath =

I'd rather not be held to this standard all the time, yes I'm a perfectionist, but at some level it's just not worth it. There will always be things that aren't immediately obvious from just the name, in which case programmers can read comments, the source code, run the code themselves, etc.

But it's also entirely subjective which name is best. In this case, _I_ think `deconstructPath` _is_ still the best name, and me being the original author of the code should give that opinion some weight.

In particular, I also think `deconstructPath` being non-obvious is even a good thing, because what the function does _is_ in fact non-obvious and non-trivial, I'd rather people look at the definition and comment instead of assuming they know what it means.
