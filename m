From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 04 Aug 2020 22:45:57 +0000
Message-ID: <94642.rc465371797@nixpkgs.nixlore.dev>
In-Reply-To: <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r465371797
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -105,12 +105,12 @@ patchShebangs() {
>  }
>  
>  patchShebangsAuto () {
> -    if [ -z "${dontPatchShebangs-}" -a -e "$prefix" ]; then
> +    if [[ -z "${dontPatchShebangs-}" ]] && [[ -e "$prefix" ]]; then

```suggestion
    if [[ -z "${dontPatchShebangs-}" && -e "$prefix" ]]; then
```
