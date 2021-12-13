From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 18:15:20 +0000
Message-ID: <150066.rc768006085@nixpkgs.nixlore.dev>
In-Reply-To: <150066.rc767976262@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.rc767976262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r768006085
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -73,6 +73,8 @@ To package Dotnet applications, you can use `buildDotnetModule`. This has simila
>  
>  * `projectFile` has to be used for specifying the dotnet project file relative to the source root. These usually have `.sln` or `.csproj` file extensions. This can be an array of multiple projects as well.
>  * `nugetDeps` has to be used to specify the NuGet dependency file. Unfortunately, these cannot be deterministically fetched without a lockfile. This file should be generated using `nuget-to-nix` tool, which is available in nixpkgs.
> +* `packNupkg` is used to pack project as a nupkg and save it in `$out/share`. If set to `true`, this derivation can be used as a dependency in `projectReferences` for another dotnet project.
> +* `projectReferences` has to be used to resolve `ProjectReference` project items. Referenced projects can be packed with `buildDotnetModule` builder with `packNupkg=true` attribute and passed in a list in `projectReferences`. NuGet packages that are passed to `projectReferences` attribute are discovered by `nuget init` command.

fixed in the updated commit
