From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation: clarify the meaning of the legacyPackages attribute name
Date: Fri, 28 Oct 2022 16:22:15 +0000
Message-ID: <197951.rc1008242912@nixpkgs.nixlore.dev>
In-Reply-To: <197951.patch.1ce3a00b0515@nixpkgs.nixlore.dev>
References: <197951@nixpkgs.nixlore.dev> <197951.patch.1ce3a00b0515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197951#discussion_r1008242912
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -45,6 +45,15 @@
> [...]
>        };
>  
> +      # The "legacy" in `legacyPackages` doesn't imply that the packages exposed
> +      # through this attribute are "legacy" packages. Instead, `legacyPackages`
> +      # is used here as a substitute attribute name for `packages`. The problem
> +      # with `packages` is that it makes operations like `nix flake show
> +      # nixpkgs` unusably slow due to the sheer number of packages the Nix CLI
> +      # needs to iterate through. But when the Nix CLI sees a `legacyPackages`

We spoke a bit more on this this morning and the problem is more that, currently, Nixpkgs is a recursive attrset which is expensive to evaluate in its entirety, not (only) that `nix flake show` with thousands of packages is slow.

So essentially "iterat{e,ing} through" -> "evaluating" would mostly resolve my issues, I think.
