From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Mon, 03 Apr 2023 22:50:00 +0000
Message-ID: <222633.rc1156521289@nixpkgs.nixlore.dev>
In-Reply-To: <222633.rc1156492270@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.rc1156492270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1156521289
X-GitHub-Login: ashleyghooper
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

Those were supplied by one of the maintainers of the upstream build, because without `CI=true` the game version displays as e.g. `2.81-dirty` on the main menu and elsewhere in the game, which indicates a non-release build.
The build time is less prominent but I think by convention the upstream project likes it to be set as at the time the build happened.
