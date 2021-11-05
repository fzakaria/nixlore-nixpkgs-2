From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sanic: 21.3.4 -> 21.9.1, sanic-routing: 0.6.2 -> 0.7.2
Date: Fri, 05 Nov 2021 00:23:36 +0000
Message-ID: <144672.rc743313431@nixpkgs.nixlore.dev>
In-Reply-To: <144672.patch.07e0891d170e@nixpkgs.nixlore.dev>
References: <144672@nixpkgs.nixlore.dev> <144672.patch.07e0891d170e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144672#discussion_r743313431
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -23,28 +22,19 @@
> [...]
> -
>    postPatch = ''
>      # Loosen dependency requirements.
>      substituteInPlace setup.py \
> -      --replace '"pytest==5.2.1"' '"pytest"' \
> +      --replace '"pytest==6.2.5"' '"pytest"' \
>        --replace '"gunicorn==20.0.4"' '"gunicorn"' \
>        --replace '"pytest-sanic",' "" \

While `sanic` still declares `pytest-sanic` as dependencies, it doesn't use it for anything as it is clear that the removal also doesn't broke anything.
