From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.202 -> 6.0.300
Date: Sat, 21 May 2022 00:01:01 +0000
Message-ID: <173116.rc878602543@nixpkgs.nixlore.dev>
In-Reply-To: <173116.patch.bcbdfeb41567@nixpkgs.nixlore.dev>
References: <173116@nixpkgs.nixlore.dev> <173116.patch.bcbdfeb41567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173116#discussion_r878602543
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/updater.sh b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
> @@ -27,8 +31,9 @@ export DOTNET_NOLOGO=1
>  export DOTNET_CLI_TELEMETRY_OPTOUT=1
>  
>  for i in $platforms; do
> -  nix-shell -p dotnet-sdk_6 --argstr system $i --run "
> +  nix-shell -I nixpkgs="$nixpkgs_path" -p dotnet-sdk_6 --argstr system $i --run "
>       mkdir ./nuget_pkgs-$i
> +     dotnet --info

```suggestion
```
