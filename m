From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: Treat --forked problems on darwin
Date: Tue, 04 Oct 2022 03:58:06 +0000
Message-ID: <194308.rc986412004@nixpkgs.nixlore.dev>
In-Reply-To: <194308.patch.2ba40b566960@nixpkgs.nixlore.dev>
References: <194308@nixpkgs.nixlore.dev> <194308.patch.2ba40b566960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194308#discussion_r986412004
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/setup-hook.sh b/pkgs/development/python-modules/pytest-xdist/setup-hook.sh
> @@ -1,14 +1,13 @@
> [...]
> +        "--forked"
>      )
>  
> -    # Calling os.fork on darwin leads to crashes
> -    # https://github.com/python/cpython/issues/77906
> +    # Using --forked on darwin leads to crashes when fork safety is
> +    # enabled. https://github.com/python/cpython/issues/77906
>      if [[ "$OSTYPE" != "darwin"* ]]; then

I think this condition needs to be inverted now.
