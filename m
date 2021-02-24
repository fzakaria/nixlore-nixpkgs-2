From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ags: init at 3.5.0.30
Date: Wed, 24 Feb 2021 19:45:58 +0000
Message-ID: <114190.rc582252390@nixpkgs.nixlore.dev>
In-Reply-To: <114190.rc581926000@nixpkgs.nixlore.dev>
References: <114190@nixpkgs.nixlore.dev> <114190.rc581926000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114190#discussion_r582252390
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ags/default.nix b/pkgs/games/ags/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    "-Wno-dev" # kill dev warnings that are useless for packaging
> +  ];
> +
> +  # copy files that are typically fetched by git
> +  preConfigure = ''
> +    mkdir -p _deps
> +    cp -a $libAllegro _deps/allegro_content-src
> +    cp -a $libOgg _deps/ogg_content-src

Alternatively, open an issue upstream to ask if it's possible to add a cmake option to use system libraries.
