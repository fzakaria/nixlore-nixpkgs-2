From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pot: init at 0.5.0
Date: Fri, 19 May 2023 15:55:55 +0000
Message-ID: <232836.rc1199121895@nixpkgs.nixlore.dev>
In-Reply-To: <232836.patch.d35c7d8370f8@nixpkgs.nixlore.dev>
References: <232836@nixpkgs.nixlore.dev> <232836.patch.d35c7d8370f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232836#discussion_r1199121895
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pot/default.nix b/pkgs/applications/misc/pot/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    cd ..
> +    export HOME=$(mktemp -d)
> +    pnpm config set store-dir ${pnpm-deps}
> +    pnpm install --offline
> +    pnpm build

shouldn't this be part of the` buildPhase`?
