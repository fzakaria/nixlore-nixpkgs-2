From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Wed, 18 Nov 2020 23:58:43 +0000
Message-ID: <102251.rc526502141@nixpkgs.nixlore.dev>
In-Reply-To: <102251.patch.83f0bccc89b6@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev> <102251.patch.83f0bccc89b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#discussion_r526502141
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
> @@ -0,0 +1,4 @@
> +# Use the last part of the out path as hash input for the build.
> +# This should ensure that it is deterministic across rebuilds of the same
> +# derivation and not easily collide with other builds.
> +export NIX_CFLAGS_COMPILE+=" -frandom-seed=${out##*/}"

https://reproducible-builds.org/docs/randomness/
