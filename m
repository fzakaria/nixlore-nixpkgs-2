From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 14 Jan 2021 05:21:58 +0000
Message-ID: <108562.rc557050326@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc556624389@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc556624389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r557050326
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -185,15 +196,25 @@ in mkDerivation rec {
> [...]
> +    buildEnv = callPackage ./wrapper.nix {
> +      octave = self;
> +      inherit octavePackages;
> +    };
> +    withPackages = import ./with-packages.nix { inherit buildEnv octavePackages; };
> +    pkgs = octavePackages;
> +    interpreter = "${self}/bin/octave";
> +    octPkgsPath = "share/octave/octave_packages";

Actually, it was an accident. I was copying Python and Lua's respective definition files for their interpreters' `passthru` attribute set, and left that in. But, because octave doesn't use a `site-packages` directory for holding these packages, I defined a second variable `octPkgsPath` that had the exact same path.
