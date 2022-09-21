From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk: 6.0.400 -> 6.0.401
Date: Wed, 21 Sep 2022 13:09:10 +0000
Message-ID: <191962.rc976486696@nixpkgs.nixlore.dev>
In-Reply-To: <191962.rc976483881@nixpkgs.nixlore.dev>
References: <191962@nixpkgs.nixlore.dev> <191962.rc976483881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191962#discussion_r976486696
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -121,6 +122,24 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
>      };
>  
> +    updateScript =
> +      if type != "sdk" then
> +        lib.warn "${pname}-${version}: only the SDK package can be updated - this script will do nothing!"
> +        writeShellScript "dummy-update" ''
> +          echo "Doing nothing..."
> +          echo "Run the updateScript from the SDK package"

If I have a throw there, running the `maintainers/scripts/update.nix` will fail if I update all packages I maintain (since I'm also a maintainer of non-sdk packages). Doing it like that allows the script to work.
