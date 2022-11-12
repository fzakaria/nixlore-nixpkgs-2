From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: allow running scripts
Date: Sat, 12 Nov 2022 12:45:47 +0000
Message-ID: <198950.rc1020756977@nixpkgs.nixlore.dev>
In-Reply-To: <198950.rc1010448142@nixpkgs.nixlore.dev>
References: <198950@nixpkgs.nixlore.dev> <198950.rc1010448142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198950#discussion_r1020756977
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -413,7 +413,7 @@ in rec {
>      # we import package.json from the unfiltered source
>      packageJSON = ./package.json;
>  
> -    yarnFlags = defaultYarnFlags ++ ["--production=true"];
> +    yarnFlags = defaultYarnFlags ++ [ "--ignore-scripts" "--production=true" ];

Isn't it the same? This function is `mkYarnPackage` which forwards `yarnFlags` to `mkYarnModules`?
