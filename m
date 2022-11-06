From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: default nix.settings.max-jobs to 1
Date: Sun, 06 Nov 2022 21:10:09 +0000
Message-ID: <199491.rc1014892786@nixpkgs.nixlore.dev>
In-Reply-To: <199491.rc1014797765@nixpkgs.nixlore.dev>
References: <199491@nixpkgs.nixlore.dev> <199491.rc1014797765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199491#discussion_r1014892786
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -253,6 +253,12 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - The top-level `termonad-with-packages` alias for `termonad` has been removed.
>  
> +- The NixOS option `nix.settings.max-jobs` has been changed from auto to 1.
> +  This default is the same as documented in manpage for nix.conf.
> +
> +- The build environments do not set the maximum system load for make and ninja (see (treewide: drop -l$NIX_BUILD_CORES)[https://github.com/NixOS/nixpkgs/pull/192447]).
> +  Please check Nix configurations `max-jobs` and `cores` to prevent high system loads.

If that question is at me specifically, I only really care about the final docs and final set of defaults.

That's one of my problems with all this &ndash; the piece-by-piece let's-try-this approach without "agreeing" on the overall design change.  I have no idea whether `--max-jobs 1` was what all people had in mind when they :+1: the previous change.
