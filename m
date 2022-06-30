From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.types, formats: Introduce a new `secret` type and use it for generalized secret replacements in `pkgs.formats`
Date: Thu, 30 Jun 2022 12:16:21 +0000
Message-ID: <179471.rc910954221@nixpkgs.nixlore.dev>
In-Reply-To: <179471.rc910877748@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev> <179471.rc910877748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471#discussion_r910954221
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -105,6 +105,17 @@ rec {
> [...]
> +  isSecret = isType "secret";
> +  mkSecret = path:
> +    assert lib.assertMsg (types.path.check path)
> +      "lib.mkSecret: argument must be a path";
> +    {
> +      _type = "secret";
> +      _secret = path;
> +    };

> This looks promising.
> 
> I suppose this is also draft because it's missing
> 
>  * [ ]  tests, all of
>  ...
>  * [ ]  documentation
>  ...

Yes, of course.

> If you don't mind me dumping my brain here, these are some topics that need answers in order to _validate_ the solution. Those answers need not be implementations; just outlines of designs.
> 
> * Support secrets in the evaluator, such as with `deployment.keys` in NixOps. This currently relies on `lib.generators` to work, as `lib.generators` does not write to the store.
> 
> * Push secrets, as opposed to pulling from files
> 
> * Reading from commands, environment variables, systemd `LoadCredentials`
> 
> * ramfs
> 
> * support various sources, such as `nixos-rebuild` (secrets stored in e.g. `/root`?), `agenix`, `sops-nix`, etc - pluggable?

I'm not sure what the first items in the list mean, but sourcing the password from a custom command rather than just a file sounds interesting and certainly doable.

> @infinisil has done work similar work in
>
>   - https://github.com/NixOS/nixpkgs/pull/78640
>
> The name `secretPath` *may* be better, depending on how we want this type to evolve. If we add support for secrets from a command invocation, `secret` is better.

Indeed - I'll have to look more into the prior PRs. I like the idea of making the `secret` type more flexible, rather than renaming it `secretPath`.
