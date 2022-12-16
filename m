From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 16 Dec 2022 18:34:59 +0000
Message-ID: <205190.rc1051043562@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.63dd6d20db8a@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.63dd6d20db8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1051043562
X-GitHub-Login: infinisil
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

I added this additional law in the most recent commit (also tested in the property tests). While I can't find an example where this property is not already covered by the `realpath` property below, I think it's important to ensure it, since it's what we will need with a `lib.path.append = base: p: base + ("/" + p)`-like function.
