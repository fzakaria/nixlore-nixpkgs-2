From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 01 Jun 2022 01:01:17 +0000
Message-ID: <175649.rc886239643@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r886239643
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -174,6 +186,52 @@ addToSearchPath() {
> [...]
> +#   * Each variable is treated as a string, and split on whitespace;
> +#   * except variables whose names end in "Array", which are treated
> +#     as arrays.
> +_accumFlagsArray() {
> +    local name
> +    if [ -n "$__structuredAttrs" ]; then
> +        for name in "$@"; do
> +            eval 'flagsArray+=( ${'$name'+"${'$name'[@]}"} )'

This too.

```suggestion
            local -n nameref="$name"
            flagsArray+=( ${nameref+"${nameref[@]}"} )
```
