From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 22:20:50 +0000
Message-ID: <240498.rc1267354089@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266045564@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266045564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1267354089
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/utilities.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/utilities.py
> @@ -0,0 +1,71 @@
> [...]
> +    return NixStoreEntry.parse_raw(result.stdout)
> +
> +
> +def is_nonempty(it: Iterable[Any]) -> bool:
> +    """
> +    Returns True if the iterable is nonempty.
> +    """
> +    return any(True for _ in it)

Serge is correct, I wanted to short-circuit evaluation to avoid processing the entirety of the iterator to get the total length.

I used Iterators/Generators because I was dealing with multi-processing and wanted to avoid strict data structures. Most of the Path operations I'm using return an iterator of some kind, so that felt right as well.

Unfortunately, that means implementing something to check if an iterator is empty. (How is this not part of the standard library?!)
