From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/95] Fix cycle detected in Darwin->Linux cross GCC
Date: Tue, 03 Aug 2021 23:42:40 +0000
Message-ID: <96404.rc682171650@nixpkgs.nixlore.dev>
In-Reply-To: <96404.patch.459c60dda240@nixpkgs.nixlore.dev>
References: <96404@nixpkgs.nixlore.dev> <96404.patch.459c60dda240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96404#discussion_r682171650
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -241,7 +241,7 @@ postInstall() {
>      # More dependencies with the previous gcc or some libs (gccbug stores the build command line)
>      rm -rf $out/bin/gccbug
>  
> -    if type "patchelf"; then
> +    if [[ buildConfig == *"linux"* ]]; then

`[[ buildConfig == *"linux"* ]]` is always false since `linux` is not a substring of the literal string `buildConfig`. Did you mean for this to be a variable or something?
