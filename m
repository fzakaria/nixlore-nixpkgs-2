From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation: clarify the meaning of the legacyPackages attribute name
Date: Fri, 28 Oct 2022 18:33:35 +0000
Message-ID: <197951.rc1008343201@nixpkgs.nixlore.dev>
In-Reply-To: <197951.rc1008242912@nixpkgs.nixlore.dev>
References: <197951@nixpkgs.nixlore.dev> <197951.rc1008242912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197951#discussion_r1008343201
X-GitHub-Login: lucperkins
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

As expressed in that convo, ideally we'd have more thorough documentation that we can link to in lieu of this big inline comment, but I'm hoping that this is a reasonable interim solution
