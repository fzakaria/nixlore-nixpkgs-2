From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation: clarify the meaning of the legacyPackages attribute name
Date: Wed, 26 Oct 2022 18:48:21 +0000
Message-ID: <197951.rc1006069006@nixpkgs.nixlore.dev>
In-Reply-To: <197951.rc1006040951@nixpkgs.nixlore.dev>
References: <197951@nixpkgs.nixlore.dev> <197951.rc1006040951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197951#discussion_r1006069006
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -45,6 +45,14 @@
> [...]
>  
> +      # The "legacy" in `legacyPackages` doesn't imply that the packages exposed
> +      # through this attribute are "legacy" packages. Instead, `legacyPackages`
> +      # is used here as a substitute for `packages` because enumerating the
> +      # entire list of packages in Nixpkgs is quite computationally expensive
> +      # due to the sheer number of packages, which in turn makes an operation
> +      # like `nix flake show nixpkgs` unusably slow. The Nix CLI recognizes this
> +      # substitute name only in Nixpkgs; it doesn't have the same meaning in

The wiki suggests that it's specific to Nixpkgs: https://nixos.wiki/wiki/Flakes. But good to know that it's indeed _not_ hard wired.
