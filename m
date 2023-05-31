From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Wed, 31 May 2023 08:09:27 +0000
Message-ID: <235041.rc1211260522@nixpkgs.nixlore.dev>
In-Reply-To: <235041.patch.0d9142d4df02@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev> <235041.patch.0d9142d4df02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#discussion_r1211260522
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -151,3 +151,60 @@ in buildDotnetModule rec {
> [...]
> +straight from its NuGet package.
> +
> +This helper has the same arguments as `buildDotnetModule`, with a few differences:
> +
> +* `pname` and `version` are required, and will be used to find the NuGet package of the tool
> +* `nugetName` can be used to override the NuGet package name that will be downloaded, if its different from `pname`
> +* `nugetSha256` is the hash of the fetched NuGet package. Set this to `lib.fakeHash256` for the first build, and it will error out, giving you the proper hash. Also remember to update it during version updates (it will not error out if you just change the version while having a fetched package in `/nix/store`)
> +* `dotnet-runtime` is set to `dotnet-sdk` by default, remember that .NET tools fetched from NuGet require the SDK when running if changing this.

```suggestion
* `dotnet-runtime` is set to `dotnet-sdk` by default. When changing this, remember that .NET tools fetched from NuGet require an SDK.
```
Makes the sentence a bit easier to read IMO.
