From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Thu, 29 Jul 2021 13:16:19 +0000
Message-ID: <131864.rc679140238@nixpkgs.nixlore.dev>
In-Reply-To: <131864.rc678923204@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev> <131864.rc678923204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#discussion_r679140238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29471,6 +29471,12 @@ in
>  
>    rocksndiamonds = callPackage ../games/rocksndiamonds { };
>  
> +  rott = callPackage ../games/rott { };
> +
> +  rott-shareware = callPackage ../games/rott {
> +    buildShareware = true;
> +  };

Using override is preferred because if you change the path of the package definition, callPackage or add some new inputs you don't need to update two places. For example if we would override an input with an older library to fix a failing build the second package could easily be forgotten.
