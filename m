From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Thu, 19 Nov 2020 00:00:20 +0000
Message-ID: <102251.rc526502744@nixpkgs.nixlore.dev>
In-Reply-To: <102251.rc526502141@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev> <102251.rc526502141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#discussion_r526502744
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
> @@ -0,0 +1,4 @@
> +# Use the last part of the out path as hash input for the build.
> +# This should ensure that it is deterministic across rebuilds of the same
> +# derivation and not easily collide with other builds.
> +export NIX_CFLAGS_COMPILE+=" -frandom-seed=${out##*/}"

Should I add that to the code or is it just a remark for the future reader of this PR?
