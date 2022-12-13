From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 06:00:47 +0000
Message-ID: <205190.rc1046690143@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046417432@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046417432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046690143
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

How about https://github.com/NixOS/nixpkgs/pull/205190/commits/284a71b3ed78135bb92c4fa38d20ba41dd432c05
