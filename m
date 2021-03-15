From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions to remove a package
Date: Mon, 15 Mar 2021 22:23:37 +0000
Message-ID: <116475.rc594724136@nixpkgs.nixlore.dev>
In-Reply-To: <116475.patch.c0b5d5bb9e85@nixpkgs.nixlore.dev>
References: <116475@nixpkgs.nixlore.dev> <116475.patch.c0b5d5bb9e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116475#discussion_r594724136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -82,6 +82,48 @@ If a security fix applies to both master and a stable release then, similar to r
> [...]
> +    For example in this case:
> +    ```
> +    jbidwatcher = throw "jbidwatcher was discontinued in march 2021"; # added 2021-03-15
> +    ```
> +
> +    Explain shortly why the package was removed for users that still have it installed.
> +
> +1. test if the change introduced any issues with `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`

``nix-env -qaP -f . --show-trace`` with aliases off is enough. Not sure how to pass ``config.allowAliases = false;`` to it.
