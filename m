From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Mon, 14 Mar 2022 22:40:07 +0000
Message-ID: <164163.rc826437141@nixpkgs.nixlore.dev>
In-Reply-To: <164163.rc826423571@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev> <164163.rc826423571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r826437141
X-GitHub-Login: ncfavier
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

I'm not trying to port this package to makeBinaryWrapper since it doesn't depend on wrapGAppsHook. I just made the `--chdir` transformation global for uniformity.
