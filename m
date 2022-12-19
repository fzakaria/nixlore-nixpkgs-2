From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 19 Dec 2022 14:45:50 +0000
Message-ID: <205190.rc1052287428@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1051043562@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1051043562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1052287428
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +        subpath.normalise (subpath.normalise p) == subpath.normalise p
> +
> +  - (Uniqueness) There's only a single normalisation for the paths that lead to the same file system node:
> +
> +        subpath.normalise p != subpath.normalise q -> $(realpath ${p}) != $(realpath ${q})
> +
> +  - Doesn't change the result when appended to a Nix path value
> +        base + ("/" + p) == base + ("/" + subpath.normalise p)

I don't think the realpath man page comes with laws, and it kind of feels like a black box anyway, so this is great.
