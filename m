From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:10:43 +0000
Message-ID: <190129.rc965876790@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965482700@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965482700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965876790
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +            "$p" ||:
> +        fi
> +      done
> +    '';
> +
> +    passthru.packages = let
> +      artifacts = pkgs.fetchurl {
> +        url = "https://dotnetcli.azureedge.net/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.6.0.107.tar.gz";

Same reason as with the binary bootstrap sdk.  Note that the output packages from this derivation can also be used in the stage1 build, so (as with the binary sdk) this blob is only needed in stage0.
