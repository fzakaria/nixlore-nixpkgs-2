From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocket-updater-utility: 2.31.0 -> 2.37.0
Date: Sat, 02 Dec 2023 15:20:53 +0000
Message-ID: <253899.rc1412820915@nixpkgs.nixlore.dev>
In-Reply-To: <253899.patch.50948fda77c7@nixpkgs.nixlore.dev>
References: <253899@nixpkgs.nixlore.dev> <253899.patch.50948fda77c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253899#discussion_r1412820915
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/pocket-updater-utility/default.nix b/pkgs/tools/games/pocket-updater-utility/default.nix
> @@ -48,6 +48,10 @@ buildDotnetModule rec {
>    dotnet-sdk = dotnetCorePackages.sdk_6_0;
>    dotnet-runtime = dotnetCorePackages.runtime_6_0;
>  
> +  passthru = {
> +    updateScript = ./update.sh;

```suggestion
    updateScript = nix-update-script { };
```
