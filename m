From: "cmcaine" <cmcaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Sun, 08 Nov 2020 16:32:15 +0000
Message-ID: <101933.rc519447483@nixpkgs.nixlore.dev>
In-Reply-To: <101933.rc519446856@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev> <101933.rc519446856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#discussion_r519447483
X-GitHub-Login: cmcaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  nativeBuildInputs = [ curl gfortran m4 makeWrapper patchelf perl python2 which ];
> +
> +  makeFlags =
> +    let
> +      arch = head (splitString "-" stdenv.system);
> +      march = { x86_64 = stdenv.hostPlatform.platform.gcc.arch or "x86-64"; i686 = "pentium4"; }.${arch}
> +              or (throw "unsupported architecture: ${arch}");

It does. See https://julialang.org/downloads/#currently_supported_platforms for the full list of supported platforms.
