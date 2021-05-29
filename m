From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapBintoolsWith: fix dynamic linker path on NetBSD
Date: Sat, 29 May 2021 15:22:36 +0000
Message-ID: <124499.rc641950729@nixpkgs.nixlore.dev>
In-Reply-To: <124499.rc641949801@nixpkgs.nixlore.dev>
References: <124499@nixpkgs.nixlore.dev> <124499.rc641949801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124499#discussion_r641950729
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -9,10 +9,22 @@
> [...]
>  , stdenvNoCC
>  , bintools ? null, libc ? null, coreutils ? null, shell ? stdenvNoCC.shell, gnugrep ? null
> +, netbsd ? null, netbsdCross ? null
> +, sharedLibraryLoader ?
> +  if libc == null then
> +    null
> +  else if stdenvNoCC.targetPlatform.isNetBSD then
> +    if libc != targetPackages.netbsdCross.headers then

You mean in the non-cross case?  In that case, we don't have anything to set it to, because we don't have a native bootstrap yet.  So it wouldn't work either way.  Do you still think this should be changed even so?
