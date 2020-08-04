From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 04 Aug 2020 22:19:44 +0000
Message-ID: <94642.rc465362441@nixpkgs.nixlore.dev>
In-Reply-To: <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r465362441
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -50,29 +50,29 @@ patchShebangs() {
> [...]
> -        read -r oldPath arg0 args <<< "$oldInterpreterLine"
> +        read -r oldInterpreterLine < "$f"
> +        read -r oldPath arg0 args <<< "${oldInterpreterLine:3}"
> 
> -        if [ -z "$pathName" ]; then
> -            if [ -n "$strictDeps" ] && [[ "$f" = "$NIX_STORE"* ]]; then
> +        if [[ -z "$pathName" ]]; then
> +            if [[ -n "$strictDeps" ]] && [[ "$f" = "$NIX_STORE"* ]]; then

```suggestion
            if [[ -n $strictDeps && $f == "$NIX_STORE"* ]]; then
```
