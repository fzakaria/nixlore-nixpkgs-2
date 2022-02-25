From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Fri, 25 Feb 2022 08:30:37 +0000
Message-ID: <157907.rc814568084@nixpkgs.nixlore.dev>
In-Reply-To: <157907.patch.d536e0a0eb54@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev> <157907.patch.d536e0a0eb54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#discussion_r814568084
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -39,8 +39,18 @@ let
> [...]
>    basePkgs = with pkgs;
> -    [ glibcLocales
> -      (if isMultiBuild then glibc_multi else glibc)
> +    let
> +      # use FHS aware variant which will respect /etc/ld.so.cache
> +      # avoids need for LD_LIBRARY_PATH in most cases
> +      glibc_multi-fhs = if isMultiBuild then
> +          pkgs.glibc_multi.override (_: {

would this part also resolve #161803 ?
