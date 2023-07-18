From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 01:57:36 +0000
Message-ID: <240498.rc1266093033@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266045564@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266045564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1266093033
X-GitHub-Login: samuela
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

ah I guess my question was really why this function was necessary in the first place. eg it seems as though lists would be equally performant and would not require hand-rolling these sort of functions... not a big deal either way tho
