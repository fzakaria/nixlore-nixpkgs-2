From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Fri, 30 Sep 2022 08:39:15 +0000
Message-ID: <193033.rc984356285@nixpkgs.nixlore.dev>
In-Reply-To: <193033.patch.9a94932f3851@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.patch.9a94932f3851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r984356285
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -25,6 +26,8 @@ buildDotnetModule rec {
>    dotnet-sdk = dotnetCorePackages.sdk_3_1;
>    dotnet-runtime = dotnetCorePackages.runtime_3_1;
>  
> +  dotnetRestoreFlags = [ "--runtime ${dotnet-sdk.systemToDotnetRid stdenvNoCC.targetPlatform.system}" ];

Maybe we should consider adding this flag by default to dotnet-restore-hook.sh?

If yes, then we should also consider adding an ability to override it (when ie. building a windows version)
