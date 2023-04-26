From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Wed, 26 Apr 2023 12:48:40 +0000
Message-ID: <197547.rc1177830234@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1175504111@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1175504111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1177830234
X-GitHub-Login: infinisil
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

I'm not sure I get the connection to `types.configuration`, can you elaborate? I also don't yet know why `types.configuration` would be needed.
