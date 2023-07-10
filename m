From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokefinder: 4.0.1 -> 4.1.1
Date: Mon, 10 Jul 2023 22:39:36 +0000
Message-ID: <242569.rc1258978615@nixpkgs.nixlore.dev>
In-Reply-To: <242569.rc1258977184@nixpkgs.nixlore.dev>
References: <242569@nixpkgs.nixlore.dev> <242569.rc1258977184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242569#discussion_r1258978615
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/pokefinder/default.nix b/pkgs/tools/games/pokefinder/default.nix
> @@ -1,45 +1,72 @@
> [...]
> +    sha256 = "fYBeWc9eYLbj4+ku1jwaO5ISL8a7WJnBHJ4qz4W8RHA=";
>      fetchSubmodules = true;
> +    # the repo has identical cmake and CMake folders, causing issues on macOS
> +    postFetch = if stdenv.isDarwin then ''
> +    mv $out/cmake $out/cmake.tmp
> +    mv $out/cmake.tmp $out/CMake
> +    '' else ''
> +    rm -rf $out/cmake

It does not (I've confirmed this). The issue is that 4.1.0-4.1.1 accidentally include identical `cmake` and `CMake` folders, while on macOS `/nix/store` is on a case-insensitive filesystem (leading to only one of the two being created). After `postFetch` is run, both Linux and macOS have just the `CMake` folder.
