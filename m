From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 04 Jul 2023 19:31:15 +0000
Message-ID: <234651.rc1252305666@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1252305666
X-GitHub-Login: roberth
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

This needs tests.

 - Overriding up to `mkDerivation` is tested in `pkgs/test/overriding.nix`. This function is not language specific, so it could be tested there too.

 - Other than that, a couple of languages have their own files in that directory. You can't let Python be beat by PHP, no? ;) I'm sure you can think of some examples that test how the python logic works, e.g. invocations of `extendMkDerivation` or `extendMkDerivationModified.
