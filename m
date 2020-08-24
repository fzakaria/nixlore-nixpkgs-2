From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Mon, 24 Aug 2020 03:40:12 +0000
Message-ID: <96051.rc475325324@nixpkgs.nixlore.dev>
In-Reply-To: <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r475325324
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swspotify/default.nix b/pkgs/development/python-modules/swspotify/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  preConfigure = ''
> +    substituteInPlace setup.py \
> +      --replace 'requests>=2.24.0' 'requests~=2.23.0'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/SwagLyrics/SwSpotify";
> +    description = "Cross-platform library to get the currently playing song and artist from Spotify without using the API or the internet";

usually description is a small statement
```suggestion
    description = "Library to get the currently playing song and artist from Spotify";
```
