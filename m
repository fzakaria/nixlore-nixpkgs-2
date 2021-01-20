From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 21:54:22 +0000
Message-ID: <108562.rc561332184@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc561296494@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc561296494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r561332184
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/fits/default.nix b/pkgs/development/octave-modules/fits/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://octave.sourceforge.io/fits/index.html";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ KarlJoad ];
> +    description = "Functions for reading, and writing FITS (Flexible Image Transport System) files using cfitsio";
> +    # Marked this way until KarlJoad gets cfitsio as a runtime dependency.

In the initial commits, I just got all the packages into Nix. During that time, I didn't have a robust way of giving runtime-dependencies needed by packages to Octave. Now that I do, I have a branch (not in this PR, yet) where I fix up most of the packages that have runtime dependencies and remove the `broken = true;` flag. I am still working out some kinks in those before I pull them (and squash them) back into here.

There are still some packages that are still marked with `broken = true` because their runtime dependency doesn't exist in nixpkgs yet.
