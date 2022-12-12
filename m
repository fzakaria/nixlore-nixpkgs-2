From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 21:39:23 +0000
Message-ID: <205190.rc1046416135@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046406750@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046406750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046416135
X-GitHub-Login: roberth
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

I doubt that a comparison to a shell command is a useful description. It seems to rely entirely on `realpath` having the same property, yet it doesn't dare to make it an equality. Only seasoned scripters will appreciate appreciate a reference to `realpath -ms`. It is new to me, but maybe I'm not seasoned enough. :man_cook: ;)
