From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft_gsl: 2.1.0 -> 3.1.0
Date: Sun, 18 Jul 2021 11:06:01 +0000
Message-ID: <130527.rc671824642@nixpkgs.nixlore.dev>
In-Reply-To: <130527.patch.2cceb4b94829@nixpkgs.nixlore.dev>
References: <130527@nixpkgs.nixlore.dev> <130527.patch.2cceb4b94829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130527#discussion_r671824642
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/microsoft_gsl/default.nix b/pkgs/development/libraries/microsoft_gsl/default.nix
> @@ -1,44 +1,49 @@
> [...]
>  
> -  installPhase = ''
> -    mkdir -p $out/include
> -    mv ../include/ $out/
> -  '';
> +  # check phase just runs the unit tests, so skip it if
> +  # we're doing a cross build
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

Is this not the default for checks anyway?
