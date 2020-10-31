From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Sat, 31 Oct 2020 21:26:01 +0000
Message-ID: <102251.rc515541503@nixpkgs.nixlore.dev>
In-Reply-To: <102251.rc515532235@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev> <102251.rc515532235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#discussion_r515541503
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
> @@ -0,0 +1,2 @@
> +#export NIX_SET_BUILD_ID=${SOURCE_DATE_EPOCH:1}
> +export NIX_CFLAGS_COMPILE+=" -frandom-seed=${SOURCE_DATE_EPOCH:1} "

I even think that $SOURCE_DATE_EPOCH has that problem. I've not yet come up with a good idea here. Apparently, based on random googling, a single, static value that is the same across all builds isn't great. This went to the extend of being different per input file (e.g. it's hash). I am not convinced or an expert here :/
