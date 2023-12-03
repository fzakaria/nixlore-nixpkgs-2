From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunvox: Refactor, add myself as maintainer
Date: Sun, 03 Dec 2023 20:36:40 +0000
Message-ID: <246544.rc1413203059@nixpkgs.nixlore.dev>
In-Reply-To: <246544.rc1413182362@nixpkgs.nixlore.dev>
References: <246544@nixpkgs.nixlore.dev> <246544.rc1413182362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246544#discussion_r1413203059
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sunvox/default.nix b/pkgs/applications/audio/sunvox/default.nix
> @@ -1,49 +1,88 @@
> [...]
> +    libglvnd
> +    libX11
> +    libXi
> +    SDL2
> +  ];
>  
> -  unpackPhase = "unzip $src";
> +  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [

I don't understand the question? It *will* be in the rpath once put into `runtimeDependencies`.
