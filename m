From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Mon, 14 Mar 2022 22:21:01 +0000
Message-ID: <164163.rc826427282@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r826427282
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/assaultcube/default.nix b/pkgs/games/assaultcube/default.nix
> @@ -52,13 +52,13 @@ stdenv.mkDerivation rec {
>        install -Dpm644 packages/misc/icon.png $out/share/pixmaps/assaultcube.png
>  
>        makeWrapper $out/bin/ac_client $out/bin/${pname} \
> -        --run "cd $out/$gamedatadir" --add-flags "--home=\$HOME/.assaultcube/v1.2next --init"
> +        --chdir "$out/$gamedatadir" --add-flags "--home=\$HOME/.assaultcube/v1.2next --init"

Tries to expand runtime environment variable which will fail (`\$HOME`)
