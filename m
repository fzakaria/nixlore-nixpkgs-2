From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Sat, 22 Oct 2022 12:10:40 +0000
Message-ID: <186112.rc1002455305@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc1002431167@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc1002431167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r1002455305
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

Yeah interesting assumption. We could fix FindRe2.cmake upstream first and leave the postPatch here as it is
