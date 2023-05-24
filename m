From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry-server: Fix
Date: Wed, 24 May 2023 16:01:25 +0000
Message-ID: <233837.rc1204442404@nixpkgs.nixlore.dev>
In-Reply-To: <233837.patch.dfdb06dad356@nixpkgs.nixlore.dev>
References: <233837@nixpkgs.nixlore.dev> <233837.patch.dfdb06dad356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233837#discussion_r1204442404
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -215,11 +213,21 @@ stdenv.mkDerivation rec {
> [...]
>      makeWrapper ${jdk}/bin/java $out/bin/mindustry-server \
>        --add-flags "-jar $out/share/mindustry-server.jar"
> +  '';
> +
> +  installPhase = with lib; ''
> +    runHook preInstall
> +  '' + optionalString enableClient ''
> +    runHook installClient

is it ok to have custom hooks? From a quick grep it looks like no other package does it
