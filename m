From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 3.2.1 -> 3.6.1
Date: Wed, 15 Jul 2020 12:02:17 +0000
Message-ID: <93165.rc454998757@nixpkgs.nixlore.dev>
In-Reply-To: <93165.rc454891362@nixpkgs.nixlore.dev>
References: <93165@nixpkgs.nixlore.dev> <93165.rc454891362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93165#discussion_r454998757
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -46,24 +49,23 @@ buildGoPackage rec {
> [...]
> -
>    '';
>  
>    buildPhase = ''
> +    runHook preBuild
>      make -C builddir
> +    runHook postBuild
>    '';

This doesn't work here as the buildPhase for go packages is a "go build" not a "make".
