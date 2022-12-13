From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 00:25:43 +0000
Message-ID: <205190.rc1046545579@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046417432@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046417432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046545579
X-GitHub-Login: roberth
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

> the current infrastructure.

You could duplicate the `lib/tests/sources.sh` approach, which is called from `release.nix` in the same directory.

If you want to test with a large amount of paths, you could batch them up, but only on the Nix side of the equation. `realpath` is a small C program so that shouldn't be too costly.

I would appreciate it, as it adds more credence to the stated laws.
