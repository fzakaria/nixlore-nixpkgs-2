From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Mon, 24 Aug 2020 03:37:23 +0000
Message-ID: <96051.rc475324672@nixpkgs.nixlore.dev>
In-Reply-To: <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r475324672
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swspotify/default.nix b/pkgs/development/python-modules/swspotify/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    requests flask-cors dbus-python
> +  ];
> +  
> +  preConfigure = ''
> +    substituteInPlace setup.py \
> +      --replace 'requests>=2.24.0' 'requests~=2.23.0'

the difference is important, `~=2.23.0` is essentially `>=2.23,2.23.*` where as `~=2.23` is essentially `>=2.23,2.*`
```suggestion
      --replace 'requests>=2.24.0' 'requests~=2.23'
```
