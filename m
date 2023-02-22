From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: Add starting bits for OpenBSD cross compile
Date: Wed, 22 Feb 2023 17:38:58 +0000
Message-ID: <217707.rc1114706272@nixpkgs.nixlore.dev>
In-Reply-To: <217707.patch.023212ced577@nixpkgs.nixlore.dev>
References: <217707@nixpkgs.nixlore.dev> <217707.patch.023212ced577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217707#discussion_r1114706272
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/default.nix b/pkgs/os-specific/bsd/openbsd/default.nix
> @@ -0,0 +1,992 @@
> [...]
> +    # The makefiles define INCSDIR per subdirectory, so we have to set
> +    # something else on the command line so those definitions aren't
> +    # overridden.
> +    postPatch = ''
> +      find "$BSDSRCDIR" -name Makefile -exec \
> +        sed -i -E \
> +          -e 's_/usr/include_''${INCSDIR0}_' \
> +          {} \;

You can pass multiple files to sed at once just fine, i.e. `\;` -> `+`.
