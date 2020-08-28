From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Fri, 28 Aug 2020 16:04:49 +0000
Message-ID: <96051.rc479398130@nixpkgs.nixlore.dev>
In-Reply-To: <96051.rc477462140@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.rc477462140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r479398130
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/swaglyrics/default.nix b/pkgs/tools/misc/swaglyrics/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  preConfigure = ''
> +    substituteInPlace setup.py \
> +      --replace 'requests>=2.24.0' 'requests~=2.23'
> +  '';
> +
> +  preBuild = "export HOME=$NIX_BUILD_TOP";
> +
> +  meta = with stdenv.lib; {

usually i look at their CI for indications https://github.com/SwagLyrics/SwSpotify/blob/master/.travis.yml
