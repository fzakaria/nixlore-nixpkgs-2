From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Tue, 15 Nov 2022 12:13:43 +0000
Message-ID: <199363.rc1022714856@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1021685602@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1021685602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1022714856
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -294,16 +294,36 @@ in
> [...]
> +          options = {
> +            prefix = mkOption {
> +              type = types.path;
> +              description = lib.mdDoc "The prefix under which modules from this source are found.";
> +            };
> +            name = mkOption {
> +              type = with types; nullOr (strMatching "[a-zA-Z0-9._+-]+");
> +              default = null;

> I guess this will break if someone has two paths named `source`, which is quite likely...
>
> We could leave the store hash be, which sort of defeats the point `extraModuleSources` was [originally](https://github.com/NixOS/nixpkgs/pull/81557) intended for, but at least users will be warned?

The current behavior is that the parent directory context gets completely dropped and mislabeled (it renders as `<nixpkgs/$src.nix>`), so clearly marking non-Nixpkgs paths as such by default is an improvement. People who care about custom docs builds shouldn't have a hard time migrating. This also avoids possible unexpected churn from unstable parent directories.

> Actually, here's an alternative: introduce a new `moduleSources` option with the "ideal" type (attrsOf {prefix, urlFor}), and add a `mkChangedOptionModule` that maps paths from `extraModuleSources` to attributes in `moduleSources` using the mechanism proposed by @roberth (basename of prefix minus store hash), which comes with a warning. Seems like the best of all worlds?

If we're considering new attributes, I might as well pitch this: I think this module set source handling for docs and the recent isolated docs builds work should be unified as much as possible, using "canonical" names like `<nixpkgs/nixos/modules/programs/hello.nix>` and `<contoso/nixos/modules/programs/hello.nix>` at the core. I'd like to be able to ad-hoc extend a specific Nixpkgs module in a dedicated file and have it join the original module in an isolated docs build by assigning that specific module the same canonical path (creating an intentional collision). Additionally, if we have a mapping (attrset?) from these canonical paths to minimal module sets, any docs module dependencies could be declared (sort of like `imports`) so that evaluation still happens in as isolated chunks as possible while not special casing Nixpkgs as the one module source that gets speedy docs builds.

I don't know how much work implementing this proposal would be.
