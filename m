From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 22:05:07 +0000
Message-ID: <205190.rc1046439257@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046406750@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046406750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046439257
X-GitHub-Login: fricklerhandwerk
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

The comparison starts appearing useful once you assume that `realpath` can well be considered the reference implementation for dealing with paths. Instead of removing the property, one should add a to the design document. The sample could also use long options to be more readable, but I suppose here it's done like that to keep the line from getting too long.
