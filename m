From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 19:51:57 +0000
Message-ID: <179808.rc912219620@nixpkgs.nixlore.dev>
In-Reply-To: <179808.rc912207025@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev> <179808.rc912207025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#discussion_r912219620
X-GitHub-Login: SuperSandro2000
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

```suggestion
      unzip.overrideAttrs (oldAttrs: {
        buildFlags = oldAttrs.buildFlags ++ [ "LOCAL_UNZIP=-DNO_LCHMOD" ];
      })
```

Also we should maybe change this in unzip for all packages but that should be done in a different PR.
