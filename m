From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 04 Aug 2020 22:46:17 +0000
Message-ID: <94642.rc465371942@nixpkgs.nixlore.dev>
In-Reply-To: <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r465371942
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -105,12 +105,12 @@ patchShebangs() {
> [...]
> -    if [ -z "${dontPatchShebangs-}" -a -e "$prefix" ]; then
> +    if [[ -z "${dontPatchShebangs-}" && -e "$prefix" ]]; then
>  
>          # Dev output will end up being run on the build platform. An
>          # example case of this is sdl2-config. Otherwise, we can just
>          # use the runtime path (--host).
> -        if [ "$output" != out ] && [ "$output" = "$outputDev" ]; then
> +        if [[ "$output" != out ]] && [[ "$output" = "$outputDev" ]]; then

```suggestion
        if [[ "$output" != out && "$output" = "$outputDev" ]]; then
```
