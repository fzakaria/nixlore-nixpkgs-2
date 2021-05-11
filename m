From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 11 May 2021 08:32:25 +0000
Message-ID: <94642.rc629962027@nixpkgs.nixlore.dev>
In-Reply-To: <94642.rc628921586@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.rc628921586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r629962027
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
> +    if [[ -z "${dontPatchShebangs-}" && -e "$prefix" ]]; then

The `-a` stands for `&&`, so the code is correct. Is `dontPatchShebangs` unset by anything in the package you mention?
