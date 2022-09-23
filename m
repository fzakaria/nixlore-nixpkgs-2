From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNuGet: add support for sri hashes
Date: Fri, 23 Sep 2022 20:09:59 +0000
Message-ID: <192656.rc979031441@nixpkgs.nixlore.dev>
In-Reply-To: <192656.patch.aefcb9ca4b82@nixpkgs.nixlore.dev>
References: <192656@nixpkgs.nixlore.dev> <192656.patch.aefcb9ca4b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192656#discussion_r979031441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/fetchnuget/default.nix b/pkgs/build-support/dotnet/fetchnuget/default.nix
> @@ -4,16 +4,20 @@ attrs @
>  { pname
>  , version
>  , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}"
> +, hash ? ""
> +, sha512 ? ""

```suggestion
```
If we have sri support we don't need explicit sha512 support. This also reduces code complexity.
