From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Thu, 30 Dec 2021 04:11:12 +0000
Message-ID: <152160.rc776562148@nixpkgs.nixlore.dev>
In-Reply-To: <152160.patch.1bddc1d80050@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.patch.1bddc1d80050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r776562148
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp -r $src/api $out/lib/funkwhale
> +
> +    chmod +w $out/lib/funkwhale
> +    cp -r ${frontend}/ $out/lib/funkwhale/front

This breaks eval tests 🤷
