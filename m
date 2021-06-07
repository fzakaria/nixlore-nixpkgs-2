From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: fix darwin build
Date: Mon, 07 Jun 2021 15:21:12 +0000
Message-ID: <126082.rc646695876@nixpkgs.nixlore.dev>
In-Reply-To: <126082.patch.c6598c61e741@nixpkgs.nixlore.dev>
References: <126082@nixpkgs.nixlore.dev> <126082.patch.c6598c61e741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126082#discussion_r646695876
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
> @@ -129,22 +129,42 @@ let lispPackages = rec {
> [...]
> -        (
> -          source "$out/lib/common-lisp-settings"/*-shell-config.sh
> -          cd "$out/lib/common-lisp"/*/
> -          makeFlags="''${makeFlags:-}"
> -          make LISP=common-lisp.sh NYXT_INTERNAL_QUICKLISP=false PREFIX="$out" $makeFlags all
> -          make LISP=common-lisp.sh NYXT_INTERNAL_QUICKLISP=false PREFIX="$out" $makeFlags install
> -          cp nyxt "$out/bin/nyxt"
> -        )

This was redundant because it creates a broken build artifact `$out/bin/nyxt` which promptly gets rebuilt by the subsequent commands.
