From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 17:42:02 +0000
Message-ID: <150066.rc767981554@nixpkgs.nixlore.dev>
In-Reply-To: <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r767981554
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -85,20 +87,25 @@ To package Dotnet applications, you can use `buildDotnetModule`. This has simila
> [...]
>  Here is an example `default.nix`, using some of the previously discussed arguments:
>  ```nix
>  { lib, buildDotnetModule, dotnetCorePackages, ffmpeg }:
>  
> -buildDotnetModule rec {
> +let
> +  referencedProject = import ../../bar { ... };
> +

IIRC this is prefered by `nixpkgs-fmt`.
```suggestion
```
