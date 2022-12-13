From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 21:06:45 +0000
Message-ID: <205190.rc1047750361@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046406750@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046406750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1047750361
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +  - (Idempotency) Normalising multiple times gives the same result:
> +
> +        subpath.normalise (subpath.normalise p) == subpath.normalise p
> +
> +  - (Uniqueness) There's only a single normalisation for a path:
> +
> +        subpath.normalise p != subpath.normalise q => $(realpath -ms ${p}) != $(realpath -ms ${q})

(using `->` now)
