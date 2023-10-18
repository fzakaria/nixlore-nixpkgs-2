From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Wed, 18 Oct 2023 23:00:16 +0000
Message-ID: <250633.rc1364666906@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1364626450@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1364626450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1364666906
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -29,47 +32,70 @@ stdenv.mkDerivation rec {
> [...]
> +  installPhase = lib.optionalString (buildPythonPackage) ''
> +    runHook preInstall
> +
> +    mkdir -p $out/${python3Packages.python.sitePackages}
> +    cp build/horizon.so $out/${python3Packages.python.sitePackages}
> +
> +    runHook postInstall
> +  '';

`lib.optionalString false "..."` would evaluate to the empty string instead of `null`, so I don't expect this would work.

Anyway, reverted.
