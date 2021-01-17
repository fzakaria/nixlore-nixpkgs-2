From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sun, 17 Jan 2021 20:23:37 +0000
Message-ID: <108562.rc559233371@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558595088@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558595088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r559233371
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/fem-fenics/default.nix b/pkgs/development/octave-modules/fem-fenics/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    url = "https://octave.sourceforge.io/download.php?package=${pname}-${version}.tar.gz";
> +    sha256 = "1xd80nnkschldvrqx0wvrg3fzbf8sck8bvq24phr5x49xs7b8x78";
> +  };
> +
> +  buildInputs = [
> +    dolfin
> +    fenics
> +    pkg-config

Yes. I just need to have fenics as a library that I can access. Right now it's only present if `pythonPackages.fenics` is present, but I have no way to access `fenics`, so I will leave the `broken = true` label for now.
