From: "alwinber" <alwinber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] io: 2015.11.11 -> 2017.09.06
Date: Wed, 24 Feb 2021 13:22:22 +0000
Message-ID: <114168.rc581953640@nixpkgs.nixlore.dev>
In-Reply-To: <114168.rc581834803@nixpkgs.nixlore.dev>
References: <114168@nixpkgs.nixlore.dev> <114168.rc581834803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114168#discussion_r581953640
X-GitHub-Login: alwinber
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

i added a checkInstallPhase, because checkPhase did not find a lib.
I also looked into the upstream test suite and decided not to include it, because some of the tests are failing independently of nix (also failing on Ubuntu when manually compiled).
