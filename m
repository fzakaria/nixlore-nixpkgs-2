From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/games: switch to fetchFromGitHub
Date: Sun, 19 Sep 2021 21:38:28 +0000
Message-ID: <138531.rc711806831@nixpkgs.nixlore.dev>
In-Reply-To: <138531.patch.4a6c33d2ba7d@nixpkgs.nixlore.dev>
References: <138531@nixpkgs.nixlore.dev> <138531.patch.4a6c33d2ba7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138531#discussion_r711806831
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stuntrally/default.nix b/pkgs/games/stuntrally/default.nix
> @@ -1,34 +1,61 @@
> [...]
> +  NIX_CFLAGS_COMPILE = "-fpermissive";
>  
>    preConfigure = ''
>      pushd data
> -    tar xf ${tracks}
> -    mv tracks-${version} tracks
> +    ln -s ${tracks} tracks
>      popd

`pushd` and `popd` are not needed here

(I can't apply suggestions here for some reason)
