From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 04 Aug 2020 22:45:14 +0000
Message-ID: <94642.rc465371553@nixpkgs.nixlore.dev>
In-Reply-To: <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r465371553
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -84,19 +84,19 @@ patchShebangs() {
> [...]
>          # Strip trailing whitespace introduced when no arguments are present
> -        newInterpreterLine="$(echo "$newPath $args" | sed 's/[[:space:]]*$//')"
> +        newInterpreterLine="$newPath $args"
> +        newInterpreterLine=${newInterpreterLine%${newInterpreterLine##*[![:space:]]}}
>  
> -        if [ -n "$oldPath" -a "${oldPath:0:${#NIX_STORE}}" != "$NIX_STORE" ]; then
> -            if [ -n "$newPath" -a "$newPath" != "$oldPath" ]; then
> +        if [[ -n "$oldPath" ]] && [[ "${oldPath:0:${#NIX_STORE}}" != "$NIX_STORE" ]]; then

```suggestion
        if [[ -n "$oldPath" && "${oldPath:0:${#NIX_STORE}}" != "$NIX_STORE" ]]; then
```
