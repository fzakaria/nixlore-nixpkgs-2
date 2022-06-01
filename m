From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 01 Jun 2022 00:32:41 +0000
Message-ID: <175649.rc886230508@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc886194333@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc886194333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r886230508
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -174,6 +186,52 @@ addToSearchPath() {
> [...]
> +            case "$name" in
> +                *Array)
> +                    eval 'flagsArray+=( ${'$name'+"${'$name'[@]}"} )' ;;
> +                *)
> +                    eval 'flagsArray+=( ${'$name'-} )' ;;
> +            esac
> +        done
> +    fi

thanks
