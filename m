From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Sat, 22 Oct 2022 09:47:39 +0000
Message-ID: <186112.rc1002431167@nixpkgs.nixlore.dev>
In-Reply-To: <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r1002431167
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    re2
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's/set ( Boost_USE_STATIC_LIBS ON )/set ( Boost_USE_STATIC_LIBS OFF )/' src/CMakeLists.txt
> +
> +    # supply our own packages rather than letting manticore download dependencies during build
> +    sed -i 's/^with_get/with_menu/' CMakeLists.txt

Shouldn't we stick to the cmakeFlag options which work and only patch the re2 specific one which doesn't seem to work? We can also think about opening an upstream bug report about the re2 flag so we don't have to patch any file in the future
