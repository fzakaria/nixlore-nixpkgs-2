From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Mon, 14 Mar 2022 22:14:21 +0000
Message-ID: <164163.rc826423571@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r826423571
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starsector/default.nix b/pkgs/games/starsector/default.nix
> @@ -57,7 +57,8 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/starsector.sh \
>        --prefix PATH : ${lib.makeBinPath [ openjdk ]} \
>        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
> -      --run 'mkdir -p ''${XDG_DATA_HOME:-~/.local/share}/starsector; cd '"$out"
> +      --run 'mkdir -p ''${XDG_DATA_HOME:-~/.local/share}/starsector' \

`--run` doesn't exist for makeBinaryWrapper, so this will fail.

This is not currently possible to port to makeBinaryWrapper since it
1. creates a directory
2. expands an environment variable at runtime
