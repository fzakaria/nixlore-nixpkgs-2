From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 15:49:41 +0000
Message-ID: <150066.rc767883492@nixpkgs.nixlore.dev>
In-Reply-To: <150066.rc767779254@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.rc767779254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r767883492
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -167,7 +181,15 @@ let
>            "''${dotnetInstallFlags[@]}"  \
>            "''${dotnetFlags[@]}"
>        done
> -    '' + (if executables != null then ''
> +    '' + (if packNupkg == true then ''
> +      for project in ''${projectFile[@]}; do
> +        dotnet pack "$project" \

Added the flags anyways, but not sure if it actually works.
I pushed two identifcal `nupkg` files from the same source into folders 1 and 2.
Unzipping them and running `diff` shows slightly different content in metadata:
```
----> sudo diff -r 1/ 2/
Only in 1/package/services/metadata/core-properties: a7270ecfd0a74421a0c186fb971930cc.psmdcp
Only in 2/package/services/metadata/core-properties: e03e72bb974f4f828dd32e810e184956.psmdcp
Binary files 1/project1.1.0.0.nupkg and 2/project1.1.0.0.nupkg differ
diff -r 1/_rels/.rels 2/_rels/.rels
4c4
<   <Relationship Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="/package/services/metadata/core-properties/a7270ecfd0a74421a0c186fb971930cc.psmdcp" Id="R5DA457155D024E05" />
---
>   <Relationship Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="/package/services/metadata/core-properties/e03e72bb974f4f828dd32e810e184956.psmdcp" Id="RD1D1A6E0E42D6FF1" />
```
