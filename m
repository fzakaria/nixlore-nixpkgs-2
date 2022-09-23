From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNuGet: add support for sri hashes
Date: Fri, 23 Sep 2022 20:10:38 +0000
Message-ID: <192656.rc979031829@nixpkgs.nixlore.dev>
In-Reply-To: <192656.patch.aefcb9ca4b82@nixpkgs.nixlore.dev>
References: <192656@nixpkgs.nixlore.dev> <192656.patch.aefcb9ca4b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192656#discussion_r979031829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,10 +1,10 @@
> [...]
>  linkFarmFromDrvs "${name}-nuget-deps" (nugetDeps {
> -  fetchNuGet = { pname, version, sha256
> +  fetchNuGet = { pname, version, sha256 ? "", sha512 ? "", hash ? ""
>      , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}" }:
>      fetchurl {
>        name = "${pname}.${version}.nupkg";
> -      inherit url sha256;
> +      inherit url sha256 sha512 hash;

```suggestion
      inherit url sha256 hash;
```
