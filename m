From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 19:25:23 +0000
Message-ID: <179808.rc912207025@nixpkgs.nixlore.dev>
In-Reply-To: <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev> <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#discussion_r912207025
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -62,10 +62,17 @@ let
>    };
>    package = if stdenv.isLinux then ./linux.nix else ./darwin.nix;
>  
> -  openasar = if withOpenASAR then callPackage ./openasar.nix { } else null;
> +  # OpenAsar fails with default unzip, throwing  "lchmod (file attributes) error: Operation not supported"
> +  unzipFix =
> +    if stdenv.isLinux then
> +      unzip.overrideAttrs (oldAttrs: {buildFlags = oldAttrs.buildFlags ++ ["LOCAL_UNZIP=-DNO_LCHMOD"];})

@SuperSandro2000 you seemed to participate in the thread in https://gitlab.alpinelinux.org/alpine/aports/-/issues/11221 -- do you have any better suggestions on how to handle this fix?
