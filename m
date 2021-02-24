From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] io: 2015.11.11 -> 2017.09.06
Date: Wed, 24 Feb 2021 10:20:45 +0000
Message-ID: <114168.rc581834803@nixpkgs.nixlore.dev>
In-Reply-To: <114168.patch.96876f1e9abe@nixpkgs.nixlore.dev>
References: <114168@nixpkgs.nixlore.dev> <114168.patch.96876f1e9abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114168#discussion_r581834803
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/io/default.nix b/pkgs/development/interpreters/io/default.nix
> @@ -32,6 +41,10 @@ stdenv.mkDerivation {
>      sed -ie \
>            "s/add_subdirectory(addons)/#add_subdirectory(addons)/g" \
>            CMakeLists.txt
> +    # Bind Libs STATIC to avoid a segfault when relinking
> +    sed -i 's/basekit SHARED/basekit STATIC/' libs/basekit/CMakeLists.txt
> +    sed -i 's/garbagecollector SHARED/garbagecollector STATIC/' libs/garbagecollector/CMakeLists.txt
> +    sed -i 's/coroutine SHARED/coroutine STATIC/' libs/coroutine/CMakeLists.txt

To detect future regressions can you add a checkPhase that just runs the interpreter to test if it does not segfault. Just in case we see more libraries that need static linking.
