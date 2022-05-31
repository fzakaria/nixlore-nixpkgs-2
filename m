From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 31 May 2022 22:47:39 +0000
Message-ID: <175649.rc886186005@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r886186005
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -14,8 +14,20 @@ if (( "${NIX_DEBUG:-0}" >= 6 )); then
> [...]
> +    __structuredAttrs=1
> +else
> +    __structuredAttrs=
> +fi
>  
> +if [ -n "$__structuredAttrs" ]; then
> +    for outputName in "${!outputs[@]}"; do
> +        eval export\ "$outputName"="${outputs[$outputName]}"

This unnecessary `eval` would break on values with whitespace or metacharacters.

```suggestion
        export "$outputName=${outputs[$outputName]}"
```
