From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 13:30:51 +0000
Message-ID: <150066.rc767758084@nixpkgs.nixlore.dev>
In-Reply-To: <150066.rc767732619@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.rc767732619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r767758084
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -60,6 +71,7 @@ let
>        inherit sha256;
>      };
>    });
> +  _localDeps = linkFarmFromDrvs "${name}-local-deps" projectReferences;

I was thinking of that, but then we restrict the usage of `projectReferences` variable for propagating arbitrary `nupkg` dependencies, which might be a handy usecase for private artifacts.
