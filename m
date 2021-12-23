From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetPackage/fetchNuGet: use `pname` instead of `name` and `baseName`
Date: Thu, 23 Dec 2021 21:10:27 +0000
Message-ID: <145090.rc774779661@nixpkgs.nixlore.dev>
In-Reply-To: <145090.patch.81eb599e8d66@nixpkgs.nixlore.dev>
References: <145090@nixpkgs.nixlore.dev> <145090.patch.81eb599e8d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145090#discussion_r774779661
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -68,9 +68,9 @@ assert nugetDeps == null -> throw "Defining the `nugetDeps` attribute is require
>  
>  let
>    _nugetDeps = linkFarmFromDrvs "${name}-nuget-deps" (import nugetDeps {
> -    fetchNuGet = { name, version, sha256 }: fetchurl {
> -      name = "nuget-${name}-${version}.nupkg";
> -      url = "https://www.nuget.org/api/v2/package/${name}/${version}";
> +    fetchNuGet = { pname, version, sha256 }: fetchurl {
> +      name = "nuget-${pname}-${version}.nupkg";

Would you mind changing this? The `linkFarmFromDrvs`'s name already expresses that it contains nuget deps.
```suggestion
      name = "${pname}-${version}.nupkg";
```

This comment applies to `osu-lazer` and `jellyfin` as well.
