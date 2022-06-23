From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: add passthru.fetch-deps-impure
Date: Thu, 23 Jun 2022 17:49:47 +0000
Message-ID: <178589.rc905307012@nixpkgs.nixlore.dev>
In-Reply-To: <178589.patch.ce04d7e29de3@nixpkgs.nixlore.dev>
References: <178589@nixpkgs.nixlore.dev> <178589.patch.ce04d7e29de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178589#discussion_r905307012
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -141,8 +175,13 @@ in stdenvNoCC.mkDerivation (args // {
> [...]
> +      ${nuget-to-nix}/bin/nuget-to-nix "$HOME/nuget_pkgs" >> "$deps_file"
>        echo "Succesfully wrote lockfile to: $deps_file"
>      '';
> -  } // args.passthru or {};
> +
> +    # A derivation which fetches the dependencies and writes a lockfile to use for "nugetDeps".
> +    # This is preferable over passthru.fetch-deps as it mimics the behavior of `dotnet restore` used in the parent derivation.
> +    # Note that this process requires networking, so the sandbox must be disabled with "--option sandbox false".

What you can do is set `__noChroot = true` on the derivation to make that more explicit. That being said, it sets a bit of a precedent as we generally disallow impure builds in nixpkgs.
