From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNuGet: add support for sri hashes
Date: Thu, 29 Sep 2022 16:19:45 +0000
Message-ID: <192656.rc983751977@nixpkgs.nixlore.dev>
In-Reply-To: <192656.patch.aefcb9ca4b82@nixpkgs.nixlore.dev>
References: <192656@nixpkgs.nixlore.dev> <192656.patch.aefcb9ca4b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192656#discussion_r983751977
X-GitHub-Login: IvarWithoutBones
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

Now that these are set by default we should probably check if both are passed since they're mutually exclusive.
