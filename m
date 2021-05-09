From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Sun, 09 May 2021 17:46:09 +0000
Message-ID: <94642.rc628921586@nixpkgs.nixlore.dev>
In-Reply-To: <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r628921586
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -105,12 +105,12 @@ patchShebangs() {
>  }
>  
>  patchShebangsAuto () {
> -    if [ -z "${dontPatchShebangs-}" -a -e "$prefix" ]; then
> +    if [[ -z "${dontPatchShebangs-}" && -e "$prefix" ]]; then

I've noticed `dontPatchShebangs` [not being respected](https://github.com/NixOS/nixpkgs/issues/117985) for the `androidStudioPackages.{canary,dev}` a bit ago, could this have anything to do with this change? 

I'm not too familair with the stdenv or bash scripting, so please disregard this comment if it does not make any sense.
```suggestion
    if [[ -z "${dontPatchShebangs-}" || -e "$prefix" ]]; then
```
