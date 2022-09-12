From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet-sdk: fix elf auto patching, add tests, misc cleanup
Date: Mon, 12 Sep 2022 06:38:01 +0000
Message-ID: <190803.rc968032176@nixpkgs.nixlore.dev>
In-Reply-To: <190803.patch.4ec86553b1dc@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev> <190803.patch.4ec86553b1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803#discussion_r968032176
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -4,7 +4,7 @@ linkFarmFromDrvs "${name}-nuget-deps" (nugetDeps {
>    fetchNuGet = { pname, version, sha256
>      , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}" }:
>      fetchurl {
> -      name = "${pname}-${version}.nupkg";
> +      name = "${pname}.${version}.nupkg";

Commit message says this is to make the output a nuget source, but IMO we should use `mkNugetSource` for that instead. It uses dotnets tooling to generate the source which should be more reliable, and it generates more metadata.
