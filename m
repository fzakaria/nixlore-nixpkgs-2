From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 21:35:37 +0000
Message-ID: <205190.rc1046413371@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046413371
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +  Laws:
> +
> +  - (Idempotency) Normalising multiple times gives the same result:
> +
> +        subpath.normalise (subpath.normalise p) == subpath.normalise p
> +
> +  - (Uniqueness) There's only a single normalisation for a path:

> There's only a single normalisation for a path

This reads like univalence, which holds for all (pure) functions.

```suggestion
  - (Uniqueness) There's only a single normalisation for the paths that lead to the same file system node:
```
