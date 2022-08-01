From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 01 Aug 2022 07:54:33 +0000
Message-ID: <176557.rc934238759@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r934238759
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -417,3 +478,183 @@ import ./make-test-python.nix
> [...]
> +
> +  # make `nix-build` traverse this attrset to evaluate nested tests
> +  recurseForDerivations = true;
> +  # …
> +}
> +```
> +
> +It has picked up on the `matrix` and only returns the derivations constructed for each choice.

```suggestion
It has picked up on the `matrix` and only returns the derivations constructed for each choice.

The arguments to the test module, which is called by `runTest` to create each configuration in the matrix, are built up as follows:
`matrix.<decision>` corresponds to the argument name to the test module.
`choice.<choice>` corresponds to the named argument's value as a string.
```
Something along these lines would have made clear to me from the start how the attributes are related to the test module arguments.
