From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 23:04:24 +0000
Message-ID: <205190.rc1046477887@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046417432@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046417432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046477887
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +  - (Uniqueness) There's only a single normalisation for a path:
> +
> +        subpath.normalise p != subpath.normalise q => $(realpath -ms ${p}) != $(realpath -ms ${q})
> +
> +  - Doesn't change the path according to `realpath -ms`:
> +
> +        $(realpath -ms ${p}) == $(realpath -ms ${subpath.normalise p})

I'm considering this future work, since there's no easy way to check this property (with `realpath`) with the current infrastructure.

I'm not sure if it's worth doing Nix-based property checks either, the 12 unit tests are already fairly extensive. I'll add it if you think it's worth it though.
