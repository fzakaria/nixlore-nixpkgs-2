From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cataclysm-dda-git: 2021-07-03 -> 2022-08-20
Date: Fri, 19 Aug 2022 19:07:08 +0000
Message-ID: <187209.rc950492146@nixpkgs.nixlore.dev>
In-Reply-To: <187209.rc950479550@nixpkgs.nixlore.dev>
References: <187209@nixpkgs.nixlore.dev> <187209.rc950479550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187209#discussion_r950492146
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
> @@ -2,9 +2,9 @@
> [...]
>  , debug ? false
>  , useXdgDir ? false
> -, version ? "2021-07-03"
> -, rev ? "9017808252e1e149446c8f8bd7a6582ce0f95285"
> -, sha256 ? "0qrvkbyg098jb9hv69sg5093b1vj8f4n75p73v01jnmyxlz3ax28"
> +, version ? "2022-08-19"
> +, rev ? "725e825d6f77d7d8cd70b9be39a5e67d5186969d"
> +, sha256 ? "sha256-h+swzUuxP7xz0iYTD2mRNgxZp47fVJ1zHiqLWOlc9Z0="

I think it's done this way because using `overrideAttrs` breaks `passthru`, which for CDDA contains a wrapper for bundling mods, as well as a builders for mods themselves (there's [a section it the Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#important-note-for-overriding-packages)).

I guess we may be able to solve this issue with overlay-style overrideable attributes now, although that's a slightly broader project.
