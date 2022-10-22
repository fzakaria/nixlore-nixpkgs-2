From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Sat, 22 Oct 2022 11:10:44 +0000
Message-ID: <186112.rc1002443333@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc1002431167@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc1002431167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r1002443333
X-GitHub-Login: jdelStrother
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

I thought it was better to let find_package do its thing and look up buildInputs automatically, but I can go back to specifying all the input paths explicitly if we prefer.

I may be confused, but I think manticore’s FindRE2.cmake is badly named - I think it needs to be FindRe2.cmake in order to be found on case-sensitive filesystems. Does anyone concur? I’ve struggled to find exactly how cmake’s FindFoo naming conventions are supposed to work.
