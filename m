From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk: 6.0.400 -> 6.0.401
Date: Tue, 20 Sep 2022 21:30:29 +0000
Message-ID: <191962.rc975831518@nixpkgs.nixlore.dev>
In-Reply-To: <191962.patch.328fe3216125@nixpkgs.nixlore.dev>
References: <191962@nixpkgs.nixlore.dev> <191962.patch.328fe3216125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191962#discussion_r975831518
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -121,6 +122,21 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
> +        majorVersion =
> +          with lib;
> +          concatStringsSep "." (take 2 (splitVersion version));
> +      in
> +      writeScript "update-dotnet-${majorVersion}" ''
> +        pushd pkgs/development/compilers/dotnet
> +        exec ${./update.sh} "${majorVersion}"
> +        popd

`popd` doesn't do anything since this executes in a subshell
```suggestion
        cd pkgs/development/compilers/dotnet
        exec ${./update.sh} "${majorVersion}"
```
