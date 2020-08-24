From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Mon, 24 Aug 2020 03:40:44 +0000
Message-ID: <96051.rc475325483@nixpkgs.nixlore.dev>
In-Reply-To: <96051.patch.56ae3c3f1196@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.patch.56ae3c3f1196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r475325483
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/swaglyrics/default.nix b/pkgs/tools/misc/swaglyrics/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    unidecode colorama beautifulsoup4 flask requests swspotify
> +  ];
> +
> +  preConfigure = ''
> +    substituteInPlace setup.py \
> +      --replace 'requests>=2.24.0' 'requests~=2.23.0'

```suggestion
      --replace 'requests>=2.24.0' 'requests~=2.23'
```
