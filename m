From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_7: 7.0.201 -> 7.0.202
Date: Sun, 19 Mar 2023 19:52:05 +0000
Message-ID: <221518.rc1141458770@nixpkgs.nixlore.dev>
In-Reply-To: <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
References: <221518@nixpkgs.nixlore.dev> <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221518#discussion_r1141458770
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -121,11 +121,13 @@ let
> [...]
> -  sdkDeps = dotnet-sdk.packages;
> +  sdkDeps = lib.lists.flatten [ dotnet-sdk.packages ];
>  
> -  sdkSource = mkNugetSource {
> -    name = "dotnet-sdk-${dotnet-sdk.version}-source";
> -    deps = [ sdkDeps ];
> +  sdkSource = let
> +    version = dotnet-sdk.version or lib.concatStringsSep "-" dotnet-sdk.versions;

```suggestion
    version = dotnet-sdk.version or (lib.concatStringsSep "-" dotnet-sdk.versions);
```
The parentheses are important: e.g. `nix-build -A ArchiSteamFarm`:

```
error: attempt to call something which is not a function but a string

       at /home/xx/.cache/nixpkgs-review/rev-e7cc9afbba6fb8d0657ed70ecabe309a34d92640/nixpkgs/pkgs/build-support/dotnet/build-dotnet-module/default.nix:127:15:

          126|   sdkSource = let
          127|     version = dotnet-sdk.version or (lib.concatStringsSep "-" dotnet-sdk.versions);
             |               ^
          128|   in mkNugetSource {
```
