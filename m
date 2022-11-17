From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: 1.18.3 -> 1.20.0
Date: Thu, 17 Nov 2022 22:58:11 +0000
Message-ID: <200554.rc1025819368@nixpkgs.nixlore.dev>
In-Reply-To: <200554.rc1025813691@nixpkgs.nixlore.dev>
References: <200554@nixpkgs.nixlore.dev> <200554.rc1025813691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200554#discussion_r1025819368
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -1,29 +1,26 @@
> [...]
> +    hash = "sha256-XgwlRdwUSl4gIRKqk6BnMAKarVvp291zk8vmNkuRWKo=";
>    };
>  
> -  strictDeps = true;
> +  patches = [
> +    # Use generated package-lock.json since upstream does not provide one in releases
> +    ./package-lock.json.patch
> +  ];

Unfortunately we do because otherwise the npm dep fetcher won't have the lock file. It's in the buildNpmPackage documentation but I'm on mobile and can't link it at the moment
