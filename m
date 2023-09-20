From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.0.0, add 3.1.0
Date: Wed, 20 Sep 2023 22:33:06 +0000
Message-ID: <256115.rc1332244346@nixpkgs.nixlore.dev>
In-Reply-To: <256115.rc1332237317@nixpkgs.nixlore.dev>
References: <256115@nixpkgs.nixlore.dev> <256115.rc1332237317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256115#discussion_r1332244346
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alice-vision/3.0.0.nix b/pkgs/development/libraries/alice-vision/3.0.0.nix
> @@ -0,0 +1,225 @@
> [...]
> +    ./find-flann.patch
> +  ];
> +
> +  # Instead of using dependencies from Git submodules, we use Nix packages
> +  # This speeds up fetching and reduces the source archive size
> +  postPatch = ''
> +    rmdir src/dependencies/nanoflann
> +    ln -s ${nanoflann} src/dependencies/nanoflann

`nanoflann` is header-only, so no compiled artifacts to use.
