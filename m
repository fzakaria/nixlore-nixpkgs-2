From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-tools: 2021.1.2 -> 2022.1.2
Date: Fri, 01 Jul 2022 18:09:44 +0000
Message-ID: <179827.rc912162979@nixpkgs.nixlore.dev>
In-Reply-To: <179827@nixpkgs.nixlore.dev>
References: <179827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179827#discussion_r912162979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22950,7 +22950,9 @@ with pkgs;
>  
>    govendor = callPackage ../development/tools/govendor { };
>  
> -  go-tools = callPackage ../development/tools/go-tools { };
> +  go-tools = callPackage ../development/tools/go-tools {
> +    buildGoModule = buildGo117Module;
> +  };

Please revert this. Go 1.17 is still the default.

Also the package compiles with 1.18 so I don't think we need it after the update.
