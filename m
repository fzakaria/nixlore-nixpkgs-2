From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package updates
Date: Fri, 19 Nov 2021 12:43:38 +0000
Message-ID: <146535.rc753160511@nixpkgs.nixlore.dev>
In-Reply-To: <146535.rc753143439@nixpkgs.nixlore.dev>
References: <146535@nixpkgs.nixlore.dev> <146535.rc753143439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146535#discussion_r753160511
X-GitHub-Login: AndersonTorres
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

Playing safe and a bit paranoid.
Stella uses a custom builder that "emulates" autotools. A parallel building can be unpredictable.
