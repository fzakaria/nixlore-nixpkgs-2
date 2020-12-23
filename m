From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] stdenv: trim random seed to avoid reference cycles
Date: Wed, 23 Dec 2020 22:24:58 +0000
Message-ID: <106954.c750496167@nixpkgs.nixlore.dev>
In-Reply-To: <106954@nixpkgs.nixlore.dev>
References: <106954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106954#issuecomment-750496167
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 13:24 23.12.20, r-burns wrote:
> @r-burns commented on this pull request.
> 
> 
> 
> > @@ -1,4 +1,7 @@
>  # Use the last part of the out path as hash input for the build.
>  # This should ensure that it is deterministic across rebuilds of the same
>  # derivation and not easily collide with other builds.
> -export NIX_CFLAGS_COMPILE+=" -frandom-seed=${out##*/}"
> +# We also truncate the hash so that it cannot cause reference cycles.
> +local outbase="${out##*/}"
> +local randomseed="${outbase:0:10}"
> 
> I was a little concerned that the seed is the same for all files, but gcc recommends each file has a unique seed. Is it important for the seed to differ for each build too?
> 

Our initial assesment was that it is enough if it differs per build and
that is exactly what the drv hash gives us.
