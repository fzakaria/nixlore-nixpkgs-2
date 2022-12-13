From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: handle `env` gracefully
Date: Tue, 13 Dec 2022 18:32:36 +0000
Message-ID: <205944.rc1047579877@nixpkgs.nixlore.dev>
In-Reply-To: <205944.patch.e14de22618dc@nixpkgs.nixlore.dev>
References: <205944@nixpkgs.nixlore.dev> <205944.patch.e14de22618dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205944#discussion_r1047579877
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -383,10 +383,12 @@ printWords() {
> [...]
> -    declare -x "${envVar}=${env[${envVar}]}"
> -done
> +if [ -n "$__structuredAttrs" ]; then
> +    # export all vars that should be in the ENV
> +    for envVar in "${!env[@]}"; do
> +        declare -x "${envVar}=${env[${envVar}]}"
> +    done
> +fi

```suggestion
# if structuredAttrs then export all vars that should be in the exported ENV
# only required with structuredAttrs because without it all attrs are already exported
if [[ -n "$__structuredAttrs" ]]; then
    for envVar in "${!env[@]}"; do
        declare -x "${envVar}=${env[${envVar}]}"
    done
fi
```
