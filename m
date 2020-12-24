From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: fix runtime error and bump to 2020.1225.0
Date: Thu, 24 Dec 2020 19:59:09 +0000
Message-ID: <106377.rc548741196@nixpkgs.nixlore.dev>
In-Reply-To: <106377.patch.58e72782e377@nixpkgs.nixlore.dev>
References: <106377@nixpkgs.nixlore.dev> <106377.patch.58e72782e377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106377#discussion_r548741196
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -69,14 +70,14 @@ in stdenv.mkDerivation rec {
> [...]
> -    shopt -s extglob
> -    rm -r $out/lib/osu/runtimes/!(${runtimeId})
>  
>      makeWrapper $out/lib/osu/osu\! $out/bin/osu\! \
>        --set DOTNET_ROOT "${dotnet-netcore}" \
> -      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}"
> +      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}" \
> +      --add-flags --tk # FIXME: Default SDL2 has cursor issues.

Can we make this flag optional (with default to true)? This way, it would be easier to debug this SDL issue (and also allow someone to force SDL/Tk if they want).
