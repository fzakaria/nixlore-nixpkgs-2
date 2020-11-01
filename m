From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Sun, 01 Nov 2020 18:42:32 +0000
Message-ID: <102251.rc515656566@nixpkgs.nixlore.dev>
In-Reply-To: <102251.rc515532235@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev> <102251.rc515532235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#discussion_r515656566
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
> @@ -0,0 +1,2 @@
> +#export NIX_SET_BUILD_ID=${SOURCE_DATE_EPOCH:1}
> +export NIX_CFLAGS_COMPILE+=" -frandom-seed=${SOURCE_DATE_EPOCH:1} "

I ended up going with the bash equivalent of `basename $out` as I want to avoid embedding a store path into the binary (and in e.g. multi-output derivations carrying a reference).
