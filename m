From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Fri, 15 Oct 2021 20:04:41 +0000
Message-ID: <141451.rc730086604@nixpkgs.nixlore.dev>
In-Reply-To: <141451.rc727719432@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev> <141451.rc727719432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#discussion_r730086604
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -11,7 +11,7 @@
>  
>        lib = import ./lib;
>  
> -      systems = lib.systems.supported.hydra;
> +      systems = lib.platforms.all;

I'm testing this through my personal [github:piperswe/nixfiles](https://github.com/piperswe/nixfiles) flake on my personal [Hydra instance](https://hydra.piperswe.me/jobset/nixfiles/main), so I need flake support for this arch for those Hydra jobs to evaluate. I suppose I could add a non-flake jobset for these arches, but that is an added level of complexity that seems unnecessary if we can just export all platforms.
