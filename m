From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation: clarify the meaning of the legacyPackages attribute name
Date: Wed, 26 Oct 2022 18:20:18 +0000
Message-ID: <197951.rc1006035766@nixpkgs.nixlore.dev>
In-Reply-To: <197951.patch.1ce3a00b0515@nixpkgs.nixlore.dev>
References: <197951@nixpkgs.nixlore.dev> <197951.patch.1ce3a00b0515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197951#discussion_r1006035766
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -45,6 +45,14 @@
>          }).nixos.manual.x86_64-linux;
>        };
>  
> +      # The "legacy" in `legacyPackages` doesn't imply that the packages exposed
> +      # through this attribute are "legacy" packages. Instead, `legacyPackages`
> +      # is used here as a substitute for `packages` because enumerating the
> +      # entire list of packages in Nixpkgs is quite computationally expensive
> +      # due to the sheer number of packages, which in turn makes an operation

More accurately, it will make `nix flake show nixpkgs --legacy` slow, as it recursively enumerates all the packages; the attribute is named as such so it can be special-cased to not do the "normal" thing for flakes.
