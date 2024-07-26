From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 26 Jul 2024 00:34:46 +0000
Message-ID: <234651.rc1692329987@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1691157994@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1691157994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1692329987
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,171 @@ rec {
> [...]
> +    # Argument set adapter, a function in the form `finalAttrs: args: { ... }`
> +    # which turns the argument set of the result build helper into that for the
> +    # base build helper.
> +    # This acts as the implementation detail of the result build helper.
> +    adaptArgs:
> +    mirrorFunctionArgs
> +      # Make the __functionArgs looks like one from a build helper accepting plain attribute set.
> +      (adaptArgs { })

Thank you for explaining. I must elaborate on the relation between attribute removal and its influence on the preference to/not inherit `__functionArgs` from the base build helper.

You're right. The argument removal doesn't make it surprising to inherit `__functionArgs` from the base build helper. The inheritance would be unexpected when the developer of the derived build helper wants people to refrain from using specific arguments from the base build helper.

Take `buildPythonPackage` and `buildPythonApplication` for example. For historical reasons, the `buildPyton*` build helpers take `checkPhase`-related arguments to determine the `installCheck` behaviors. Renaming the arguments to the `installCheckPhase`-related ones would make them more correct, but such correctness alone doesn't justify the painful mass renaming. As a result, `buildPython*` build helpers ask the user to stick to the `checkPhase`-related arguments and avoid specifying the `installCheckPhase`-related ones. Assuming that someday `stdenv.mkDerivation` provides `__functionArgs` for all its documented attributes, the `installCheckPhase`-related arguments would also appear in the `__functionArgs` of `buildPythonPackage` if `adaptMkDerivation` does the inheritance.

A counterargument would be that keeping a specific argument inside the function set pattern does not necessarily imply endorsement of such an argument. For instance, `buildGoModule` keeps `buildFlags` and `buildFlagsArray` in its set pattern but explicitly discourages its specification with evaluation warnings.
