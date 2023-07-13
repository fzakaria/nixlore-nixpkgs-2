From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 13 Jul 2023 14:24:06 +0000
Message-ID: <234651.rc1262640948@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1252305666@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1252305666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1262640948
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,4 +310,72 @@ rec {
> [...]
> +    impl:
> +    lib.copyFunctionArgs
> +      # Make the __functionArgs looks like one from a builder accepting plain attribute set.
> +      (impl { })
> +      # Adds the fixed-point style support
> +      (rattrs: (mkDerivationBase (finalAttrs:
> +        impl finalAttrs (if lib.isFunction rattrs then rattrs finalAttrs else rattrs)
> +      )));

I'll try to add some.
