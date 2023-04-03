From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Mon, 03 Apr 2023 21:57:13 +0000
Message-ID: <222633.rc1156492270@nixpkgs.nixlore.dev>
In-Reply-To: <222633.patch.193816c52ebe@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.patch.193816c52ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1156492270
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    # Required for build time to not be in 1980
> +    export SOURCE_DATE_EPOCH=$(date +%s)
> +    # This indicates the build was by a CI pipeline and prevents the resource
> +    # files from being flagged as 'dirty' due to potentially being custom built.
> +    export CI="true"

are these really needed ? this looks a bit weird and might be worth doing sthg upstream. Now I dont want to delay the merge of this further, I know it's already quite some work so if you are not interested let's merge as is.
