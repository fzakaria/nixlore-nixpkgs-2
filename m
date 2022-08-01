From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 01 Aug 2022 07:42:11 +0000
Message-ID: <176557.rc934228675@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r934228675
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -417,3 +478,183 @@ import ./make-test-python.nix
> [...]
> +```
> +
> +It has picked up on the `matrix` and only returns the derivations constructed for each choice.
> +
> +`runTest` works by invoking the module system to lazily produce all option values, and then extracts the relevant values from it.
> +This means that some options exist, but are never evaluated. For example, when `matrix` isn't empty, `nodes.<name>` is ignored in favor of `matrix.<decision>.choice.<choice>.module.nodes.<name>`.
> +
> +Nonetheless, the definitions that would contribute to `nodes.<name>` are useful, as they contribute to `matrix.<decision>.choice.<choice>.module.nodes.<name>`. The `module` option always duplicates and extends the root of the test configuration.

```suggestion
Nonetheless, the definitions in `nodes.<name>` are useful, as they contribute to `matrix.<decision>.choice.<choice>.module.nodes.<name>`.
The `module` option always duplicates and extends the root of the test configuration.
```
