From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Sat, 31 Oct 2020 20:55:59 +0000
Message-ID: <102251.rc515538630@nixpkgs.nixlore.dev>
In-Reply-To: <102251.rc515532235@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev> <102251.rc515532235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#discussion_r515538630
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
> @@ -0,0 +1,2 @@
> +#export NIX_SET_BUILD_ID=${SOURCE_DATE_EPOCH:1}
> +export NIX_CFLAGS_COMPILE+=" -frandom-seed=${SOURCE_DATE_EPOCH:1} "

It's a good question. We also had that idea.

Andi's argument was that it would prevent content-addressable outputs since the output will ten always change if $out changes.
