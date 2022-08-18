From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-headers: 2021.06.30 -> 2022.05.18
Date: Thu, 18 Aug 2022 17:40:04 +0000
Message-ID: <182909.rc949424639@nixpkgs.nixlore.dev>
In-Reply-To: <182909.patch.f0163650edcc@nixpkgs.nixlore.dev>
References: <182909@nixpkgs.nixlore.dev> <182909.patch.f0163650edcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182909#discussion_r949424639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-headers/default.nix b/pkgs/development/libraries/opencl-headers/default.nix
> @@ -1,21 +1,35 @@
> [...]
>  
> -  installPhase = ''
> -    mkdir -p $out/include/CL
> -    cp CL/* $out/include/CL
> -  '';
> +  nativeBuildInputs = [ cmake ];
> +
> +  patches = lib.optionals stdenv.isDarwin [

Please make unconditional
