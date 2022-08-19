From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: refactor
Date: Fri, 19 Aug 2022 00:28:34 +0000
Message-ID: <187118.rc949700834@nixpkgs.nixlore.dev>
In-Reply-To: <187118.patch.01dd4610f8aa@nixpkgs.nixlore.dev>
References: <187118@nixpkgs.nixlore.dev> <187118.patch.01dd4610f8aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187118#discussion_r949700834
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -3,18 +3,29 @@ packages:
> [...]
> +buildEnv {
> +  name = "dotnet-core-combined";
> +  paths = packages;
> +  pathsToLink = [ "/host" "/packs" "/sdk" "/sdk-manifests" "/shared" "/templates" ];
> +  ignoreCollisions = true;
> +
> +  nativeBuildInputs = [
> +    makeWrapper

Where does this come from?
