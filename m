From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-functions-core-tools: build from source + update to 4.0.5413
Date: Mon, 02 Oct 2023 17:06:48 +0000
Message-ID: <258202.rc1342946909@nixpkgs.nixlore.dev>
In-Reply-To: <258202.patch.6fedcb4fe157@nixpkgs.nixlore.dev>
References: <258202@nixpkgs.nixlore.dev> <258202.patch.6fedcb4fe157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258202#discussion_r1342946909
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
> @@ -1,94 +1,45 @@
> [...]
> -      unzip
> -      makeWrapper
> -      icu
> -      libunwind
> -      curl
> -      zlib
> -    ];
> +  dotnet-runtime = with dotnetCorePackages; combinePackages [

the sdk should include the aspnetcore runtime, so `combinePackages` shouldn't be need here.

also consider setting `useDotnetFromEnv` (read in the docs what it does), so that if the user wants the tool to use a newer sdk, it works properly
