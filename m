From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-functions-core-tools: build from source + update to 4.0.5413
Date: Mon, 02 Oct 2023 17:05:46 +0000
Message-ID: <258202.rc1342946061@nixpkgs.nixlore.dev>
In-Reply-To: <258202.patch.6fedcb4fe157@nixpkgs.nixlore.dev>
References: <258202@nixpkgs.nixlore.dev> <258202.patch.6fedcb4fe157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258202#discussion_r1342946061
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
> @@ -1,94 +1,45 @@
> [...]
> +    owner = "Azure";
> +    repo = "azure-functions-core-tools";
> +    rev = "${version}";
> +    sha256 = "sha256-pbhtixJh585gHTJeqtYedQzC5/LL/Pzu5JlC9cWVW18=";
>    };
> -
> -  platformInfo = builtins.getAttr stdenv.targetPlatform.system platforms;
> +  gozip = callPackage ./gozip.nix { inherit lib fetchFromGitHub buildGoModule src version; };

you only need to pass `src` and `version` - the rest of the arguments will be filled out by `callPackage`
