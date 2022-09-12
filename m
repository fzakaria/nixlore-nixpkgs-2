From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet-sdk: fix elf auto patching, add tests, misc cleanup
Date: Mon, 12 Sep 2022 12:35:25 +0000
Message-ID: <190803.rc968361986@nixpkgs.nixlore.dev>
In-Reply-To: <190803.rc968032176@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev> <190803.rc968032176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803#discussion_r968361986
X-GitHub-Login: corngood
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

This makes the structure match e.g. `Private.SourceBuilt.Artifacts.*.tar.gz`, which is used directly as a source when building the sdk.

There's also a `fetchNuGet` in `github-runner` and `fetchnuget` with both use name.version.
