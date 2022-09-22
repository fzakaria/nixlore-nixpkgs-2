From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Thu, 22 Sep 2022 13:17:28 +0000
Message-ID: <186316.rc977644463@nixpkgs.nixlore.dev>
In-Reply-To: <186316.patch.b520a29c117b@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev> <186316.patch.b520a29c117b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#discussion_r977644463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
> @@ -12,19 +18,32 @@ in mkYarnPackage rec {
> [...]
> +    sha256 = "sha256-tSH8UfjfubIQupSZ9T9SbbKnJcFfGDj4DLDkOpKtGMs=";
>    };
> 
>    packageJSON = ./package.json;
> -  yarnNix = ./yarn-dependencies.nix;
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";
> +    sha256 = "sha256-UPhibxSqadu69OfY0FheXxRWK7H2SU+6awzUp8kGo4I=";

This isn't automatically updated at the moment, right?
