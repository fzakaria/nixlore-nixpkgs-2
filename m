From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: refactor
Date: Fri, 19 Aug 2022 01:15:08 +0000
Message-ID: <187118.rc949716381@nixpkgs.nixlore.dev>
In-Reply-To: <187118.rc949700834@nixpkgs.nixlore.dev>
References: <187118@nixpkgs.nixlore.dev> <187118.rc949700834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187118#discussion_r949716381
X-GitHub-Login: GGG-KILLER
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

Oh right, my bad, I actually forgot to copy the rest of the args from my dogfood overlay, will be fixing this shortly
