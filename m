From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Thu, 02 Nov 2023 22:11:53 +0000
Message-ID: <253179.rc1380834714@nixpkgs.nixlore.dev>
In-Reply-To: <253179.rc1379357464@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.rc1379357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1380834714
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    bzip2
> +    cereal_1_3_2
> +    tbb_2021_8
> +    libgff
> +    libstaden-read
> +  ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
> +
> +  nativeBuildInputs = [ cmake boost pkg-config bash curl jemalloc ];

> What is this sorcery? Do you have any recommended reading for me?

The difference between nativeBuildInputs and buildInputs is that the first set of packages is used at build time (when compiling) whereas the second set is required by the program that is being compiled. Enabling `strictDeps` enforces this separation a bit more than the default (lenient) settings. This is explained in more detail in the [docs](https://ryantm.github.io/nixpkgs/stdenv/stdenv/#ssec-stdenv-dependencies-overview).
