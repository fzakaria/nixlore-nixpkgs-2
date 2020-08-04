From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 04 Aug 2020 22:16:00 +0000
Message-ID: <94642.rc465360973@nixpkgs.nixlore.dev>
In-Reply-To: <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r465360973
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -50,29 +50,29 @@ patchShebangs() {
> [...]
> 
> -        if $(echo "$oldPath" | grep -q "/bin/env$"); then
> +        if [[ "$oldPath" == *"/bin/env" ]]; then
>              # Check for unsupported 'env' functionality:
>              # - options: something starting with a '-'
>              # - environment variables: foo=bar
> -            if $(echo "$arg0" | grep -q -- "^-.*\|.*=.*"); then
> +            if [[ "$arg0" == "-"* ]] || [[ "$arg0" == *"="* ]]; then

Could simplify to
```suggestion
            if [[ $arg0 == "-"* || $arg0 == *"="* ]]; then
```
or even (I believe)
```suggestion
            if [[ $arg0 == -* || $arg0 == *=* ]]; then
```
but I think the first is a bit more clear.
