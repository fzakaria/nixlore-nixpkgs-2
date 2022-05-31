From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 31 May 2022 23:04:50 +0000
Message-ID: <175649.rc886194333@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r886194333
X-GitHub-Login: andersk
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

Same.

```bash
        for name in "$@"; do
            local -n nameref="$name"
            case "$name" in
                *Array)
                    flagsArray+=( ${nameref+"${nameref[@]}"} ) ;;
                *)
                    flagsArray+=( ${nameref-} ) ;;
            esac
        done
```
