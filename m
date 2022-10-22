From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Sat, 22 Oct 2022 11:03:49 +0000
Message-ID: <186112.rc1002442126@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc1002430995@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc1002430995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r1002442126
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    icu.dev
> +    libstemmer
> +    mariadb-connector-c
> +    re2
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's/set ( Boost_USE_STATIC_LIBS ON )/set ( Boost_USE_STATIC_LIBS OFF )/' src/CMakeLists.txt

I’m not good at cmake, but AIUI `SET(Foo ON)` will see Foo even if it’s already been specified from a flag. Doesn’t it need CACHE in order to be override from the cmake flags? Or am I missing something?
