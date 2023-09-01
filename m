From: "gradientvera" <gradientvera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: 0.21.1 -> 0.22.1
Date: Fri, 01 Sep 2023 13:24:33 +0000
Message-ID: <240410.rc1313025846@nixpkgs.nixlore.dev>
In-Reply-To: <240410.rc1313021706@nixpkgs.nixlore.dev>
References: <240410@nixpkgs.nixlore.dev> <240410.rc1313021706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240410#discussion_r1313025846
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix b/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
> @@ -121,7 +121,7 @@ buildDotnetModule rec {
>  
>    postInstall = ''
>      mkdir -p $out/lib/space-station-14-launcher/loader
> -    cp -r SS14.Loader/bin/${buildType}/*/* $out/lib/space-station-14-launcher/loader/
> +    cp -r SS14.Loader/bin/${buildType}/*/*/* $out/lib/space-station-14-launcher/loader/

As mentioned in the PR description, for some reason the loader files were now being copied under `loader/linux-x64` instead of just `loader`, which makes the launcher unable to find and load them correctly.
