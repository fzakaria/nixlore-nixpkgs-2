From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Wed, 18 Oct 2023 22:50:23 +0000
Message-ID: <250633.rc1364656995@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1364626450@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1364626450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1364656995
X-GitHub-Login: jue89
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

> I'm not sure about this expression, it looks that `installPhase` is empty for the non-Python package.

If the `installPhase` is empty, it should pick the default one provided by the builder, or am I wrong? At least I'm able to build the binary and the produced `result` has everything I expect to be present.

Currently, horizon-eda has no `install` target for the python module. We can't get around ugly solutions, I guess?

> I'd suggest putting most of the logic in `// lib.optionalAttrs buildPythonPackage { ... }` after meta, or we just go back to [2a97676](https://github.com/NixOS/nixpkgs/commit/2a97676bc1f456b0409344383b463d003c425eb9). What do you think?

Idk. I'm a newbie and it's hard for me to tell which one is the better solution. I would do every change you ask for if this helps to bring this one upstream.
