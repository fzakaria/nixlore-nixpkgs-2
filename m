From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Thu, 10 Feb 2022 22:30:35 +0000
Message-ID: <157626.rc804183941@nixpkgs.nixlore.dev>
In-Reply-To: <157626.patch.7f94906083b3@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev> <157626.patch.7f94906083b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#discussion_r804183941
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/formula/default.nix b/pkgs/applications/science/logic/formula/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nugetDeps = ./nuget.nix;
> +  projectFile = "Src/CommandLine/CommandLine.csproj";
> +
> +  postInstall = ''
> +    makeWrapper ${dotnetCorePackages.sdk_5_0}/bin/dotnet $out/bin/formula \
> +      --add-flags "$out/lib/formula-dotnet/CommandLine.dll" \
> +      --set PATH ${dotnetCorePackages.sdk_5_0}/bin \

This is not required either since the wrapper directly executes dotnet, see the produced wrapper:
```bash
> cat ./result/bin/formula
#! /nix/store/2kh3c4v2vf6d6xg6c9n8zvfpwf3zzwca-bash-5.1-p12/bin/bash -e
export PATH='/nix/store/q7mryvcblq8x4442dprlm1k8aa02zqaz-dotnet-runtime-5.0.12/bin'
export DYLD_LIBRARY_PATH='/nix/store/al4riklfry07z9h6v6sxm6z6wmn4ic2k-formula-dotnet-2.0/lib/formula-dotnet/runtimes/macos/native'${DYLD_LIBRARY_PATH:+':'}$DYLD_LIBRARY_PATH
exec "/nix/store/q7mryvcblq8x4442dprlm1k8aa02zqaz-dotnet-runtime-5.0.12/bin/dotnet"  /nix/store/al4riklfry07z9h6v6sxm6z6wmn4ic2k-formula-dotnet-2.0/lib/formula-dotnet/CommandLine.dll "$@"
```
It also doesn't seem to try and call any dotnet tools from what i can tell.
