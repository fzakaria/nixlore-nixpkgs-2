From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package updates
Date: Fri, 19 Nov 2021 14:40:33 +0000
Message-ID: <146535.rc753249013@nixpkgs.nixlore.dev>
In-Reply-To: <146535.rc753143439@nixpkgs.nixlore.dev>
References: <146535@nixpkgs.nixlore.dev> <146535.rc753143439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146535#discussion_r753249013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/stella/default.nix b/pkgs/misc/emulators/stella/default.nix
> @@ -7,19 +7,22 @@
> [...]
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ SDL2 ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
>  
> -  enableParallelBuilding = true;

parallel building can speed up build times by a lot which also benefits hydra if the jobs are faster done. If the script is really incompatible it should be explicitly disabled with a comment so that it is kept disabled when enableParallelBuilding is switched to true by default.
