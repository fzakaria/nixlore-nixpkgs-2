From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Sat, 21 May 2022 10:43:09 +0000
Message-ID: <173671.rc878680846@nixpkgs.nixlore.dev>
In-Reply-To: <173671.rc878165717@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev> <173671.rc878165717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#discussion_r878680846
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -143,5 +143,12 @@ python3Packages.buildPythonApplication rec {
> [...]
>      platforms = platforms.linux;
> +    # ModuleNotFoundErrors during build:
> +    # - requests_oauthlib
> +    # - discogs_client
> +    # - mpd
> +    # - xdg
> +    # - flask
> +    broken = true;

Gonna drop the commit for now, but have to circle back to it in the end if it doesn't get fixed. I agree that it should be done differently though.
