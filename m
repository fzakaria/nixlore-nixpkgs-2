From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Tue, 29 Jun 2021 18:48:58 +0000
Message-ID: <128503.rc660879328@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660010116@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660010116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r660879328
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -61,13 +63,41 @@ makeWrapper() {
> [...]
> +                        # - *:/bin:*
> +                        # - *:/bin
> +                        echo "OLDIFS=\$IFS"
> +                        echo "value=${value@Q}"
> +                        echo "IFS=${separator@Q}"
> +                        echo "for v in \$value; do"
> +                        echo "  tmp="
> +                        echo "  for e in \$$varName; do"

I had this code in mind

https://github.com/NixOS/nixpkgs/blob/e2508a8e57eb8a6478f2b39fc5c7106654cfea41/pkgs/stdenv/generic/setup.sh#L160-L163

which uses normal globs. (Incidentally, I think `--suffix` should behave like `addToSearchPath`.)
