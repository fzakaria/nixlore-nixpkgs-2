From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 05 Aug 2022 11:44:37 +0000
Message-ID: <176557.rc938732104@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc934238759@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc934238759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r938732104
X-GitHub-Login: roberth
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

Changing to
```suggestion
It has picked up on the `matrix` and only returns the derivations constructed for each choice.

The arguments to the test module, which is called by `runTest` to create each configuration in the matrix, are built up as follows:
 - `<decision>` in `matrix.<decision>` corresponds to the argument name to the test module.
 - `<choice>` in `choice.<choice>` corresponds to the named argument's value as a string. Non-string values can be set with `_module.args` or other options inside [`choice.<choice>.module`](#opt-matrix._name_.choice._name_.module).

```
