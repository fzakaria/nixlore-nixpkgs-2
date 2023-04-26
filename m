From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Wed, 26 Apr 2023 17:45:06 +0000
Message-ID: <197547.rc1178209661@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1175504111@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1175504111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1178209661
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

`evalModules` takes modules with a `_class` and checks it against `_module.class`.
`types.configuration` takes `_module.class` from the `evalModules` return value and checks it against the type's `class`.

> why `types.configuration` would be needed

Submodule is generally preferable, but `evalModules` results do occur in flake-parts; for example [`nixosConfigurations`](https://flake.parts/options/flake-parts.html#opt-flake.nixosConfigurations).

I wouldn't mind defining the type elsewhere, but `lib.types` is a natural place for it.
Crucially though, the `(evalModules _)._module.class` is an "actual" class, and is not used as an expected class anymore, regardless of `types.configuration`.
