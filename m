From: "Prunkles" <Prunkles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNuGet: add support for sri hashes
Date: Sat, 03 Feb 2024 02:12:12 +0000
Message-ID: <192656.rc1476920234@nixpkgs.nixlore.dev>
In-Reply-To: <192656.rc983751977@nixpkgs.nixlore.dev>
References: <192656@nixpkgs.nixlore.dev> <192656.rc983751977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192656#discussion_r1476920234
X-GitHub-Login: Prunkles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,10 +1,10 @@
>  { linkFarmFromDrvs, fetchurl }:
>  { name, nugetDeps }:
>  linkFarmFromDrvs "${name}-nuget-deps" (nugetDeps {
> -  fetchNuGet = { pname, version, sha256
> +  fetchNuGet = { pname, version, sha256 ? "", hash ? ""

Won't the `fetchurl` check it by itself? Why should we duplicate this logic here if it anyway passes to `fetchurl`?
