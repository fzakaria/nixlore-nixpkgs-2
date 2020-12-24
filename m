From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] stdenv: trim random seed to avoid reference cycles
Date: Thu, 24 Dec 2020 00:48:42 +0000
Message-ID: <106954.rc548334296@nixpkgs.nixlore.dev>
In-Reply-To: <106954.rc548053752@nixpkgs.nixlore.dev>
References: <106954@nixpkgs.nixlore.dev> <106954.rc548053752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106954#discussion_r548334296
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

Ok, I ended up using a command substitution. Looks a little odd but avoids any namespace pollution
