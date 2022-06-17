From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infra-arcana: init at 21.0.1
Date: Fri, 17 Jun 2022 20:39:50 +0000
Message-ID: <178069.rc900488982@nixpkgs.nixlore.dev>
In-Reply-To: <178069.rc900483559@nixpkgs.nixlore.dev>
References: <178069@nixpkgs.nixlore.dev> <178069.rc900483559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178069#discussion_r900488982
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/infra-arcana/default.nix b/pkgs/games/infra-arcana/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake makeWrapper ];
> +  buildInputs = [ SDL2 SDL2_image SDL2_mixer ];
> +
> +  # Need to use a newer version of the Catch2 header file to get a
> +  # glibc 2.34-related fix.
> +  patches = [ ./updateCatch2.patch ];

I just realized this too, and was [asking in Matrix about it](https://matrix.to/#/!KqkRjyTEzAGRiZFBYT:nixos.org/$l10vOGyrNi9Q3LKooPzkyvb1jgii3hN2rMHNv72nvrQ?via=nixos.org&via=matrix.org&via=tchncs.de). I'm definitely trying to upstream the version update, as they're using a pretty outdated one. I think I should better put this PR on hold/draft until it's upstreamed.

Could be that it takes a while, as the tests in their `develop` branch are currently broken. I'd hope that they get fixed and I'd update this PR with the development version then.
