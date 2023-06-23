From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Fri, 23 Jun 2023 12:38:09 +0000
Message-ID: <239349.rc1239765783@nixpkgs.nixlore.dev>
In-Reply-To: <239349.rc1239712749@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev> <239349.rc1239712749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#discussion_r1239765783
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/inkscape/extensions
> +    make install DESTDIR=$out PREFIX=

Neat idea! A couple of thoughts:

1. I've added a patch to get their `Makefile` to use `PREFIX` and changed things to just use the default `installPhase`. However, I'm not optimistic about upstreaming it (because it would change the default value for `UDEV` from `/lib/udev` to `/usr/lib/udev`). Did you have something else in mind?
2. In order to use the default `installPhase` with mk-python-derivation.nix, it looks like I have to either set `format = "other";`, or specify `dontUsePipInstall = true;`. I opted for the `dontUsePipInstall` approach.
