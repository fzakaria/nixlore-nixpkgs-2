From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: build Arc from source
Date: Sun, 10 Jan 2021 19:07:47 +0000
Message-ID: <108274.rc554609394@nixpkgs.nixlore.dev>
In-Reply-To: <108274.rc554598351@nixpkgs.nixlore.dev>
References: <108274@nixpkgs.nixlore.dev> <108274.rc554598351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108274#discussion_r554609394
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -81,66 +120,76 @@ let
> [...]
> -  installClient = ''
> +
> +  installPhase = with stdenv.lib; optionalString enableClient ''
>      install -Dm644 desktop/build/libs/Mindustry.jar $out/share/mindustry.jar
>      mkdir -p $out/bin
> -    makeWrapper ${jre}/bin/java $out/bin/mindustry \
> -      ${stdenv.lib.optionalString stdenv.isLinux "--prefix LD_LIBRARY_PATH : ${alsaLib}/lib"} \
> +    makeWrapper ${jdk}/bin/java $out/bin/mindustry \

Maybe this should have been done in a seperate commit with an explanation, but there is a reason:
For modern java versions (>8) there is no JRE package anymore (the JDK is intended to be used for development and at runtime), so the `jre` attribute points to a very outdated version of Java.
