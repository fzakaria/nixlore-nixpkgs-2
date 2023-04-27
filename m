From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 27 Apr 2023 18:23:11 +0000
Message-ID: <197547.rc1179538396@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1175504111@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1175504111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1179538396
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -110,8 +79,12 @@ rec {
> [...]
>                    specialArgs ? {}
> -                , # This would be remove in the future, Prefer _module.args option instead.
> -                  args ? {}
> +                , # `class`:
> +                  # A nominal type for modules. When set and non-null, this adds a check to
> +                  # make sure that only compatible modules are imported.
> +                  # This would be remove in the future, Prefer _module.args option instead.
> +                  class ? null

I've implemented the `(evalModules _).class` idea, but reverted the rename. Having to explain that these `*Class` names all refer to the same thing is not so great. The role of the class variable can be inferred from context, and since they have to be equal anyway, it doesn't even matter much which is which. Adding qualifiers in front of it unnecessarily eats brain space.
The `configuration` qualifier (in `configurationClass`) is implied by the `_type`, so I don't think we need to repeat it. It's unlikely to be ambiguous with the domain, and unlikely to conflict with a potential other framework, which should probably also use `_` prefixes for its framework-specific fields.
