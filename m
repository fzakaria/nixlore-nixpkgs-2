From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 17 Apr 2023 18:21:39 +0000
Message-ID: <197547.rc1169119286@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1169119286
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -110,8 +79,12 @@ rec {
> [...]
> -                , # This would be remove in the future, Prefer _module.args option instead.
> -                  args ? {}
> +                , # `class`:
> +                  # A nominal type for modules. When set and non-null, this adds a check to
> +                  # make sure that only compatible modules are imported.
> +                  # This would be remove in the future, Prefer _module.args option instead.
> +                  class ? null
> +                , args ? {}

```suggestion
                , # A nominal type for modules. When set and non-null, this adds a check to
                  # make sure that only compatible modules are imported.
                  class ? null
                , # This would be remove in the future, Prefer _module.args option instead.
                  args ? {}
```
