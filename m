From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] stdenv: trim random seed to avoid reference cycles
Date: Wed, 23 Dec 2020 21:24:08 +0000
Message-ID: <106954.rc548250858@nixpkgs.nixlore.dev>
In-Reply-To: <106954.rc548053944@nixpkgs.nixlore.dev>
References: <106954@nixpkgs.nixlore.dev> <106954.rc548053944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106954#discussion_r548250858
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
> @@ -1,4 +1,7 @@
>  # Use the last part of the out path as hash input for the build.
>  # This should ensure that it is deterministic across rebuilds of the same
>  # derivation and not easily collide with other builds.
> -export NIX_CFLAGS_COMPILE+=" -frandom-seed=${out##*/}"
> +# We also truncate the hash so that it cannot cause reference cycles.
> +local outbase="${out##*/}"
> +local randomseed="${outbase:0:10}"

I was a little concerned that the seed is the same for all files, but gcc recommends each file has a unique seed. Is it important for the seed to differ for each build too?
